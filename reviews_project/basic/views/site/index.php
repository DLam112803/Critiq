<?php

/** @var yii\web\View $this */

$this->title = 'My Yii Application';
?>
<div class="site-index">

    <div class="jumbotron text-center bg-transparent mt-5 mb-5">
        <h1 class="display-4">Welcome to Critiq</h1>

        <p class="lead">Best website to give reviews on any services!</p>
    </div>

    <div class="body-content">

        <div class="row">
            <div class="col-lg-3 mb-3">
                <h2>Categories</h2>

                <p>List of Categories of the services on Critiq</p>

                <p><a class="btn btn-outline-secondary" href="/index.php?r=category">Category &raquo;</a></p>
            </div>
			<div class="col-lg-3 mb-3">
                <h2>Services</h2>

                <p>List of Services already listed by users on Critiq</p>

                <p><a class="btn btn-outline-secondary" href="/index.php?r=service">Services &raquo;</a></p>
            </div>
			<div class="col-lg-3 mb-3">
                <h2>Addresses</h2>

                <p>List of addresses of the services on Critiq</p>

                <p><a class="btn btn-outline-secondary" href="/index.php?r=street-address">Addresses &raquo;</a></p>
            </div>
			<div class="col-lg-3 mb-3">
                <h2>Reviews</h2>

                <p>List of reviews by users of location on Critiq</p>

                <p><a class="btn btn-outline-secondary" href="/index.php?r=service-review">Reviews &raquo;</a></p>
            </div>
        </div>

    </div>
</div>
