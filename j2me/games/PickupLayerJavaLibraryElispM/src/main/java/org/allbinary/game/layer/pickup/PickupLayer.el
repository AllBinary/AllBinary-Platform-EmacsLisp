;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer.pickup

(defclass PickupLayer (MultiPlayerGameLayer)
  ((f_pickedUpLayerInterfaceFactoryInterface :initform nil)
   (f_destroyed :initform nil)
   (f_animationInterface :initform nil)))

(JR.registerInterfaces (quote PickupLayer) (quote (PickedUpLayerInterface PickupableInterface )))

    
(defun PickupLayer.jnew_7 (l_name l_remoteInfo l_total l_pickedUpLayerInterfaceFactoryInterface l_animationInterface l_rectangle l_viewPosition)
  (let ((this (make-instance 'PickupLayer)))
    (PickupLayer.jinit_7 this l_name l_remoteInfo l_total l_pickedUpLayerInterfaceFactoryInterface l_animationInterface l_rectangle l_viewPosition)
    this))

(defun PickupLayer.jinit_7 (this l_name l_remoteInfo l_total l_pickedUpLayerInterfaceFactoryInterface l_animationInterface l_rectangle l_viewPosition)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "MultiPlayerGameLayer" 5 this l_remoteInfo (slot-value (BasicGroupFactory.jm_getInstance_0) 'f_NONE_ARRAY) l_name l_rectangle l_viewPosition)
    (setf (slot-value this 'f_pickedUpLayerInterfaceFactoryInterface) (CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY))
    
    (setf (slot-value this 'f_animationInterface) (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0)) nil)
        (jm_setCollidableInferface_1 this (jm_createBehavior_0 (CollidableAlwaysPickupNeverCollideBehaviorFactory.jm_getInstance_0)))
        (jm_setLayerWidth_1 this 10)
        (jm_setLayerHeight_1 this 10)
        (jm_init_2 this l_pickedUpLayerInterfaceFactoryInterface l_animationInterface)))
  this)

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this PickupLayer) l_pickedUpLayerInterfaceFactoryInterface l_animationInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_pickedUpLayerInterfaceFactoryInterface) l_pickedUpLayerInterfaceFactoryInterface)
        (setf (JR.lexicalField this 'f_animationInterface) l_animationInterface)
        (jm_setDestroyed_1 this nil))))

    
(unless (fboundp 'jm_initXYZ_3) (cl-defgeneric jm_initXYZ_3 (this p1 p2 p3)))
(cl-defmethod jm_initXYZ_3 ((this PickupLayer) l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (jm_setPosition_3 this l_x l_y l_z))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this PickupLayer) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_viewPosition l_viewX l_viewY)
    (cl-block jreturn
        (setf l_viewPosition (jm_getViewPosition_0 this))
        (setf l_viewX (jm_getX_0 l_viewPosition))
        (setf l_viewY (jm_getY_0 l_viewPosition))
        (jm_paintXY_3 (JR.lexicalField this 'f_animationInterface) l_graphics l_viewX l_viewY)))))

    
(unless (fboundp 'jm_paintThreed_1) (cl-defgeneric jm_paintThreed_1 (this p1)))
(cl-defmethod jm_paintThreed_1 ((this PickupLayer) l_graphics)
  (let (l_viewPosition l_viewX l_viewY)
    (cl-block jreturn
        (setf l_viewPosition (jm_getViewPosition_0 this))
        (setf l_viewX (jm_getX_0 l_viewPosition))
        (setf l_viewY (jm_getY_0 l_viewPosition))
        (jm_paintThreedXYZ_4 (JR.lexicalField this 'f_animationInterface) l_graphics l_viewX l_viewY 3))))

    
(unless (fboundp 'jm_getPickedUpLayerInterfaceFactoryInterface_0) (cl-defgeneric jm_getPickedUpLayerInterfaceFactoryInterface_0 (this)))
(cl-defmethod jm_getPickedUpLayerInterfaceFactoryInterface_0 ((this PickupLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_pickedUpLayerInterfaceFactoryInterface)))))

    
(unless (fboundp 'jm_setPickedUp_0) (cl-defgeneric jm_setPickedUp_0 (this)))
(cl-defmethod jm_setPickedUp_0 ((this PickupLayer))
  (let ()
    (cl-block jreturn
        (jm_setDestroyed_1 this t))))

    
(unless (fboundp 'jm_isDestroyed_0) (cl-defgeneric jm_isDestroyed_0 (this)))
(cl-defmethod jm_isDestroyed_0 ((this PickupLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_destroyed)))))

    
(unless (fboundp 'jm_setDestroyed_1) (cl-defgeneric jm_setDestroyed_1 (this p1)))
(cl-defmethod jm_setDestroyed_1 ((this PickupLayer) l_destroyed)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_destroyed) l_destroyed)
        (if (jm_isDestroyed_0 this)
            (progn
            (jm_add_1 (DestroyedLayerProcessor.jm_getInstance_0) this))))))

    
(unless (fboundp 'jm_damage_2) (cl-defgeneric jm_damage_2 (this p1 p2)))
(cl-defmethod jm_damage_2 ((this PickupLayer) l_damage l_damageType)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getDamage_1) (cl-defgeneric jm_getDamage_1 (this p1)))
(cl-defmethod jm_getDamage_1 ((this PickupLayer) l_damageType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this PickupLayer) l_gl)
  (let (l_openGLSurfaceChangedInterface)
    (cl-block jreturn
        (setf l_openGLSurfaceChangedInterface (JR.lexicalField this 'f_animationInterface))
        (jm_set_1 l_openGLSurfaceChangedInterface l_gl))))
(JR.inheritStatics "PickupLayer" "MultiPlayerGameLayer")
(JR.inheritStatics "PickupLayer" "PickedUpLayerInterface")
(JR.inheritStatics "PickupLayer" "PickupableInterface")


(JR.classPackage "PickupLayer" "org.allbinary.game.layer.pickup")

