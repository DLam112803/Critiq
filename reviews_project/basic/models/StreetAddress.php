<?php

namespace app\models;

use Yii;

/**
 * This is the model class for table "street_address".
 *
 * @property int $id
 * @property int $street_number
 * @property string $street_name
 * @property string $city
 * @property string $state
 * @property int $postal_code
 *
 * @property Service[] $services
 */
class StreetAddress extends \yii\db\ActiveRecord
{


    /**
     * {@inheritdoc}
     */
    public static function tableName()
    {
        return 'street_address';
    }

    /**
     * {@inheritdoc}
     */
    public function rules()
    {
        return [
            [['street_number', 'street_name', 'city', 'state', 'postal_code'], 'required'],
            [['street_number', 'postal_code'], 'integer'],
            [['street_name', 'city', 'state'], 'string', 'max' => 255],
        ];
    }

    /**
     * {@inheritdoc}
     */
    public function attributeLabels()
    {
        return [
            'id' => 'ID',
            'street_number' => 'Street Number',
            'street_name' => 'Street Name',
            'city' => 'City',
            'state' => 'State',
            'postal_code' => 'Postal Code',
        ];
    }

    /**
     * Gets query for [[Services]].
     *
     * @return \yii\db\ActiveQuery
     */
    public function getServices()
    {
        return $this->hasMany(Service::class, ['street_address_id' => 'id']);
    }

}
