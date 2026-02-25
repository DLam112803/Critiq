<?php

namespace app\models;

use Yii;

/**
 * This is the model class for table "service".
 *
 * @property int $id
 * @property string $name
 * @property string $description
 * @property int $category_id
 * @property int|null $street_address_id
 *
 * @property Category $category
 * @property ServiceReview[] $serviceReviews
 * @property StreetAddress $streetAddress
 */
class Service extends \yii\db\ActiveRecord
{


    /**
     * {@inheritdoc}
     */
    public static function tableName()
    {
        return 'service';
    }

    /**
     * {@inheritdoc}
     */
    public function rules()
    {
        return [
            [['street_address_id'], 'default', 'value' => null],
            [['name', 'description', 'category_id'], 'required'],
            [['category_id', 'street_address_id'], 'integer'],
            [['name'], 'string', 'max' => 255],
            [['description'], 'string', 'max' => 2000],
            [['category_id'], 'exist', 'skipOnError' => true, 'targetClass' => Category::class, 'targetAttribute' => ['category_id' => 'id']],
            [['street_address_id'], 'exist', 'skipOnError' => true, 'targetClass' => StreetAddress::class, 'targetAttribute' => ['street_address_id' => 'id']],
        ];
    }

    /**
     * {@inheritdoc}
     */
    public function attributeLabels()
    {
        return [
            'id' => 'ID',
            'name' => 'Name',
            'description' => 'Description',
            'category_id' => 'Category ID',
            'street_address_id' => 'Street Address ID',
        ];
    }

    /**
     * Gets query for [[Category]].
     *
     * @return \yii\db\ActiveQuery
     */
    public function getCategory()
    {
        return $this->hasOne(Category::class, ['id' => 'category_id']);
    }

    /**
     * Gets query for [[ServiceReviews]].
     *
     * @return \yii\db\ActiveQuery
     */
    public function getServiceReviews()
    {
        return $this->hasMany(ServiceReview::class, ['service_id' => 'id']);
    }

    /**
     * Gets query for [[StreetAddress]].
     *
     * @return \yii\db\ActiveQuery
     */
    public function getStreetAddress()
    {
        return $this->hasOne(StreetAddress::class, ['id' => 'street_address_id']);
    }

}
