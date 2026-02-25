<?php

namespace app\models;

use Yii;

/**
 * This is the model class for table "users".
 *
 * @property int $id
 * @property string $email
 * @property string $password
 * @property string $name
 * @property string $username
 * @property string $authKey
 * @property ServiceReview[] $serviceReviews
 */
class Users extends \yii\db\ActiveRecord implements \yii\web\IdentityInterface 
{


    /**
     * {@inheritdoc}
     */
    public static function tableName()
    {
        return 'users';
    }

    /**
     * {@inheritdoc}
     */
    public function rules()
    {
        return [
            [['email', 'password', 'name', 'username', 'authKey'], 'required'],
            [['email', 'password', 'name', 'username', 'authKey'], 'string', 'max' => 255],
        ];
    }

    /**
     * {@inheritdoc}
     */
    public function attributeLabels()
    {
        return [
            'id' => 'ID',
            'email' => 'Email',
            'password' => 'Password',
            'name' => 'Name',
			'username' => 'Username', 
			'authKey' => 'AuthKey',
        ];
    }

    /**
     * Gets query for [[ServiceReviews]].
     *
     * @return \yii\db\ActiveQuery
     */
    public function getServiceReviews()
    {
        return $this->hasMany(ServiceReview::class, ['user_id' => 'id']);
    }
	
	public function getId()
	{
		return $this->id;
	}
	
	public static function findIdentity($id)
	{
		return self::findOne($id);
	}
	
	public function getAuthKey()
	{
		return $this->authKey;
	}
	
	public function validateAuthKey($authKey)
	{
		return $this->authKey === $authKey;
	}
	
	public static function findIdentityByAccessToken($token, $type = null)
	{
		throw new \yii\base\NotSupportedException();
	}
	
	public static function findByUsername($username)
	{
		return self::findOne(['username'=>$username]);
	}
	
	public function validatePassword($password)
	{
		return $this->password === $password;
	}
}
