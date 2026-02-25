<?php

use yii\helpers\Html;

/** @var yii\web\View $this */
/** @var app\models\StreetAddress $model */

$this->title = 'Create Street Address';
$this->params['breadcrumbs'][] = ['label' => 'Street Addresses', 'url' => ['index']];
$this->params['breadcrumbs'][] = $this->title;
?>
<div class="street-address-create">

    <h1><?= Html::encode($this->title) ?></h1>

    <?= $this->render('_form', [
        'model' => $model,
    ]) ?>

</div>
