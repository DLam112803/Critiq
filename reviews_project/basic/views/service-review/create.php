<?php

use yii\helpers\Html;

/** @var yii\web\View $this */
/** @var app\models\ServiceReview $model */

$this->title = 'Create Service Review';
$this->params['breadcrumbs'][] = ['label' => 'Service Reviews', 'url' => ['index']];
$this->params['breadcrumbs'][] = $this->title;
?>
<div class="service-review-create">

    <h1><?= Html::encode($this->title) ?></h1>

    <?= $this->render('_form', [
        'model' => $model,
    ]) ?>

</div>
