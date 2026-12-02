/* Preloader: fade out the loading screen once the page has loaded. */
(function ($) {
	"use strict";

	$(window).on("load", function () {
		// force page scroll position to top at page refresh
		$("html, body").animate({ scrollTop: 0 }, "normal");

		// fade out the loading animation, then the overlay covering the page
		$("#loader").fadeOut("slow", function () {
			$("#preloader").delay(300).fadeOut("slow");
		});
	});
})(jQuery);
