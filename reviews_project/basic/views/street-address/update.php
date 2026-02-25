<?php

use yii\helpers\Html;

/** @var yii\web\View $this */
/** @var app\models\StreetAddress $model */

$this->title = 'Update Street Address: ' . $model->id;
$this->params['breadcrumbs'][] = ['label' => 'Street Addresses', 'url' => ['index']];
$this->params['breadcrumbs'][] = ['label' => $model->id, 'url' => ['view', 'id' => $model->id]];
$this->params['breadcrumbs'][] = 'Update';
?>
<div class="street-address-update">

    <h1><?= Html::encode($this->title) ?></h1>

    <?= $this->render('_form', [
        'model' => $model,
    ]) ?>

</div>
