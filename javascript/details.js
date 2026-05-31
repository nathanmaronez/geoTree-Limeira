$(document).ready(function () { // Execute after the DOM is ready
    // Get the modal
    var modal = $("#myModal");

    // Get the image and insert it inside the modal - use its "alt" text as a caption
    var img = $(".img-fluid");
    var modalImg = $("#img01");
    var captionText = $("#caption");
    img.on("click", function(){
        modal.show();
        modalImg.attr("src", $(this).attr("src"));
        modalImg.attr("alt", $(this).attr("alt"));
        modalImg.attr("title", $(this).attr("alt"));
        captionText.text($(this).attr("alt"));
    });

    // Get the modal class but not the content
    var modalContent = $(".modalPhoto-content");
    modalContent.on("click", function(event) {
        event.stopPropagation(); // Prevent the click from propagating to the modal
    });

    // When the user clicks anywhere outside of the modal content, close the modal
    var span = $(".modalPhoto");

    // When the user clicks on <span> (x), close the modal
    span.on("click", function() {
        modal.hide();
    });

    // generate QR code
    jQuery('#qrcode').qrcode({width: 150,height: 150, text: jQuery('#qrcode').data('url')});
});
