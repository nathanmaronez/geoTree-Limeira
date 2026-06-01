$(document).ready(function () { // Execute after the DOM is ready
    $(document).on('click', '#filterBtnGrid', function () {
        toggleFilterForm();
    });

	$("#themeToggle").click(function () {
		$("body").toggleClass("dark-mode");
	});

	$("#closeBtn").click(function () {
		$("#sidebar").removeClass("active");
		//remove active class from all markers
		document.querySelectorAll(".treeIcon.active").forEach(icon => icon.classList.remove("active"));
	});

	$("#filterBtn").click(function () {
		$("#geoFilterDiv").toggleClass("active");
		$("#filterBtn").toggleClass("active");
	});

	$(".btnOpenMaps").click(function () {
		var url = $(this).attr("rel");
		window.open(url, "_blank");
	});

	jQuery('.treeIcon').on('click', function (e) {
		e.preventDefault();
		var treeId = $(this).data('tree-id');
	});

	// Close sidebar when clicking on the map
	$(document).click(function (event) {
		if (!$(event.target).closest("#sidebar, .navbar, .leaflet-marker-icon").length) {
			// $("#closeBtn").click();
		}
	});

	jQuery('#treeFilterForm')
	.on('submitend.cf_form', function(ev, data) {
        cfgrid.search('treeGrid', data);
		$('#btnExportTreeGrid').attr('rel', 'index.cfm?fuseaction=tabela.export&export=true&' + $('#treeFilterForm').serialize());
	})
	.on('reset.cf_form', function() {
		jQuery('select[multiple]').multipleSelect('uncheckAll');
		jQuery('#btnSubmit-treeFilterForm').click();
	});

	$(document).on('click', '.btnExport', function (ev, data) {
		window.location.replace($(this).attr("rel"))
    });

    // Grid right click
    $(document).on('rowaction.cf_grid', '#treeGrid', function (event, row, $li) {
        if ($li.hasClass('li-breadcrumb')) {
            $('#treeBC').cf_breadcrumb('addLevel', $li.data('title'), $li.attr('rel'), function () {
				$('#qrcode').css('top', '130px');
			});
        }
    });

    $(document).on('click', '.btnImport', function (ev, data) {
        window.location.replace($(this).attr("rel"))
    });

    // Import File Submission
    $(document).on("submitend.cf_form", "#importFileForm", function (ev, data) {
        cfgrid.refresh("treeGrid");
        $('.modal-body').html(data);
        $('.modal-footer').remove();
    });

	jQuery('select[multiple]').multipleSelect().on('selectloaded.cf_form', function() {
		jQuery(this).multipleSelect('refresh');
	});
});

function toggleFilterForm() {
    $('#treeFilterDiv').toggle('fast', function () {
        $('#treeGridDiv').toggleClass('span9')
        $('#filterBtnGrid').toggleClass('active')
    })
}
