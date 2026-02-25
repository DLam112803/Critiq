<?php

use app\models\ServiceReview;
use yii\helpers\Html;
use yii\helpers\Url;
use yii\grid\ActionColumn;
use yii\grid\GridView;

/** @var yii\web\View $this */
/** @var app\models\ServiceReviewSearch $searchModel */
/** @var yii\data\ActiveDataProvider $dataProvider */

$this->title = 'Service Reviews';
$this->params['breadcrumbs'][] = $this->title;
?>
<div class="service-review-index">

    <h1><?= Html::encode($this->title) ?></h1>

    <?php if (!Yii::$app->user->isGuest): ?>
    <p>
        <?= Html::a('Create Service Review', ['create'], ['class' => 'btn btn-success']) ?>
    </p>
<?php endif; ?>

    <?php // echo $this->render('_search', ['model' => $searchModel]); ?>

    <?= GridView::widget([
        'dataProvider' => $dataProvider,
        'filterModel' => $searchModel,
        'columns' => [
            ['class' => 'yii\grid\SerialColumn'],

            'id',
            'user_id',
            'service_id',
            'review',
            'rating',
            (Yii::$app->user->isGuest
        ? [
            'class' => \yii\grid\ActionColumn::className(),
            'template' => '{view}',
            'urlCreator' => function ($action, ServiceReview $model, $key, $index, $column) {
                return Url::toRoute([$action, 'id' => $model->id]);
            },
        ]
        : [
            'class' => \yii\grid\ActionColumn::className(),
            'template' => '{view} {update} {delete}',
            'urlCreator' => function ($action, ServiceReview $model, $key, $index, $column) {
                return Url::toRoute([$action, 'id' => $model->id]);
            },
        ]
    )
        ],
    ]); ?>


</div>
