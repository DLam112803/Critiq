<?php

use app\models\StreetAddress;
use yii\helpers\Html;
use yii\helpers\Url;
use yii\grid\ActionColumn;
use yii\grid\GridView;

/** @var yii\web\View $this */
/** @var app\models\StreetAddressSearch $searchModel */
/** @var yii\data\ActiveDataProvider $dataProvider */

$this->title = 'Street Addresses';
$this->params['breadcrumbs'][] = $this->title;
?>
<div class="street-address-index">

    <h1><?= Html::encode($this->title) ?></h1>

    <?php if (!Yii::$app->user->isGuest): ?>
    <p>
        <?= Html::a('Create Street Address', ['create'], ['class' => 'btn btn-success']) ?>
    </p>
<?php endif; ?>

    <?php // echo $this->render('_search', ['model' => $searchModel]); ?>

    <?= GridView::widget([
        'dataProvider' => $dataProvider,
        'filterModel' => $searchModel,
        'columns' => [
            ['class' => 'yii\grid\SerialColumn'],

            'id',
            'street_number',
            'street_name',
            'city',
            'state',
            //'postal_code',
            (Yii::$app->user->isGuest
				? [
				'class' => \yii\grid\ActionColumn::className(),
				'template' => '{view}',
				'urlCreator' => function ($action, StreetAddress $model, $key, $index, $column) {
					return Url::toRoute([$action, 'id' => $model->id]);
				},
			]
			:[
				'class' => \yii\grid\ActionColumn::className(),
				'template' => '{view} {update} {delete}',
				'urlCreator' => function ($action, StreetAddress $model, $key, $index, $column) {
					return Url::toRoute([$action, 'id' => $model->id]);
            },
			]
		)
        ],
    ]); ?>


</div>
