var map = null;
var markers = [];
var points = [];
var markerCluster = null;
var overlay = null;

function initialize() {
    var mapOptions = {
        zoom: 14,
        center: new google.maps.LatLng(-22.566, -47.400),
        mapTypeId: google.maps.MapTypeId.HYBRID,
        mapId: '23fefe8a6fa364d8bbfc534f',
        mapTypeControl: true,
        mapTypeControlOptions: {
            style: google.maps.MapTypeControlStyle.DEFAULT,
            position: google.maps.ControlPosition.TOP_RIGHT
        }
    };

    map = new google.maps.Map(document.getElementById('map-canvas'), mapOptions);

    // primeira carga
    loadTrees();
}

function loadTrees(formData = "") {
    points = [];

    $.ajax({
        url: `index.cfm?fuseAction=home.getTrees&json=true&${formData}`,
        type: 'GET',
        dataType: 'json',
        success: function (data) {
            markers.forEach(m => m.map = null);
            markers = [];

            if (markerCluster) markerCluster.clearMarkers();
            if (overlay) overlay.setMap(null);

            data.forEach(function(tree) {
                var ponto = new google.maps.LatLng(tree.lat, tree.lng);

                const iconElement = document.createElement("div");
                iconElement.className = "custom-marker";
                iconElement.innerHTML = `<div class="marker"><i class="fa-solid fa-tree treeIcon"></i></div>`;
                iconElement.style.textAlign = "center";

                const marker = new google.maps.marker.AdvancedMarkerElement({
                    position: ponto,
                    title: tree.nome,
                    content: iconElement
                });

                marker.addListener("gmp-click", function() {
                    document.querySelectorAll(".treeIcon.active").forEach(icon => icon.classList.remove("active"));
                    iconElement.querySelector(".treeIcon").classList.add("active");

                    $("#sidebar").addClass("active");
                    $.ajax({
                        url: `index.cfm?fuseAction=home.getTrees&treeId=${tree.id}`,
                        type: 'GET',
                        success: function (result) {
                            $("#sidebar .content").html(`
                                <h3>${result[0].id}</h3>
                                <p>Localização: ${result[0].lat}, ${result[0].lng}</p>
                                <p>Status de conservação: ${result[0].conservation_status_desc}</p>
                                <p>Nome da espécie: ${result[0].species_name}</p>
                                <p>Descrição da espécie: ${result[0].species_description}</p>
                                <p><a href="./?arvore=${result[0].id}" target="_blank">Mais informações <i class="fa-solid fa-arrow-up-right-from-square"></i></a></p>
                            `);
                        }
                    });
                });

                markers.push(marker);
                points.push({ position: [tree.lng, tree.lat], weight: 1 });
            });

            // criar cluster otimizado
            markerCluster = new markerClusterer.MarkerClusterer({
                map,
                markers,
                gridSize: 100,
                maxZoom: 16,
                renderer: {
                    render: ({ count, position }) => {
                        const div = document.createElement("div");
                        div.style.background = count < 50 ? "rgba(0,150,0,0.6)" :
                                               count < 200 ? "rgba(255,165,0,0.7)" :
                                                             "rgba(255,0,0,0.7)";
                        div.style.borderRadius = "50%";
                        div.style.color = "white";
                        div.style.width = "40px";
                        div.style.height = "40px";
                        div.style.display = "flex";
                        div.style.alignItems = "center";
                        div.style.justifyContent = "center";
                        div.style.fontWeight = "bold";
                        div.innerText = count;
                        return new google.maps.marker.AdvancedMarkerElement({
                            position,
                            content: div
                        });
                    }
                }
            });

            // criar heatmap com deck.gl
            overlay = new deck.GoogleMapsOverlay({
                layers: [
                    new deck.HeatmapLayer({
                        id: 'heatmap',
                        data: points,
                        getPosition: d => d.position,
                        getWeight: d => d.weight,
                        radiusPixels: 100,
                        intensity: 0.1,
                        threshold: 0.1,
                        colorRange: [
                            [0, 0, 255],
                            [0, 255, 0],
                            [255, 255, 0],
                            [255, 165, 0],
                            [255, 0, 0]
                        ]
                    })
                ]
            });
            overlay.setMap(map);
        }
    });
}

// filtro via formulário
jQuery('#geoFilterForm')
.on('submitend.cf_form', function(e) {
    e.preventDefault();
    var formData = $(this).serialize();
    loadTrees(formData);
})
.on('reset.cf_form', function() {
    jQuery('select[multiple]').multipleSelect('uncheckAll');
    jQuery('#btnSubmit-geoFilterForm').click();
});

// funções auxiliares
function toggleHeatmap(el) {
    if (el.checked) {
        if (markerCluster) markerCluster.clearMarkers();
        overlay = new deck.GoogleMapsOverlay({
            layers: [
                new deck.HeatmapLayer({
                    id: 'heatmap',
                    data: points,
                    getPosition: d => d.position,
                    getWeight: d => d.weight,
                    radiusPixels: 20,
                    intensity: 0.3,
                    threshold: 0.1,
                    colorRange: [
                        [0, 0, 255],
                        [0, 255, 0],
                        [255, 255, 0],
                        [255, 165, 0],
                        [255, 0, 0]
                    ]
                })
            ]
        });
        overlay.setMap(map);
    } else {
        if (overlay) overlay.setMap(null);
        if (markerCluster) markerCluster.addMarkers(markers);
    }
}

function toggleIcons(el) {
    if (el.checked) {
        if (overlay) overlay.setMap(null);
        markerCluster.addMarkers(markers);
    } else {
        markerCluster.clearMarkers();
    }
}

function toggleSidebar(el) {
    if (el.checked) {
        $("#sidebar").addClass("active");
    } else {
        $("#sidebar").removeClass("active");
    }
}

window.addEventListener("load", initialize);
