/* Project gallery filter: show only the cards whose class matches the clicked button's data-filter. */
$(function () {
	var $links = $("#filter a");

	$links.on("click", function (e) {
		e.preventDefault();
		var filter = $(this).data("filter");

		$links.removeClass("active");
		$(this).addClass("active");

		$(".post").show();
		if (filter !== "all") {
			$(".post").not("." + filter).hide();
		}
	});
});
