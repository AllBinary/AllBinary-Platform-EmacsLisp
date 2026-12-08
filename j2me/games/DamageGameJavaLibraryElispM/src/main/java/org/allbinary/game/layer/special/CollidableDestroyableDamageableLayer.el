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
;;;; package org.allbinary.game.layer.special

(defclass CollidableDestroyableDamageableLayer (CollidableCompositeLayer)
  ((f_groupInterface :initform nil)
   (f_readyForExplosion :initform nil)
   (f_initWidth :initform 0)
   (f_initHeight :initform 0)
   (f_initX :initform 0)
   (f_initY :initform 0)
   (f_initZ :initform 0)
   (f_partInterfaceArrayP :initform nil)
   (f_pickupBehavior :initform nil)
   (f_allBinaryGameLayerManagerP :initform nil)
   (f_isDraggable :initform nil)
   (f_isDragged :initform nil)
   (f_isDropped :initform nil)))

(JR.registerInterfaces (quote CollidableDestroyableDamageableLayer) (quote (DestroyableInterface DamageableInterface PickupCompositeInterface SpecialGameInputInterface )))

(defvar CollidableDestroyableDamageableLayer.jcell_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER :jnone)
(defun CollidableDestroyableDamageableLayer.jstatic_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER ()
  (when (eq CollidableDestroyableDamageableLayer.jcell_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER :jnone) (setq CollidableDestroyableDamageableLayer.jcell_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER nil) (setq CollidableDestroyableDamageableLayer.jcell_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  CollidableDestroyableDamageableLayer.jcell_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER)
(defun CollidableDestroyableDamageableLayer.jset_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER (value) (setq CollidableDestroyableDamageableLayer.jcell_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER value))
(gv-define-simple-setter CollidableDestroyableDamageableLayer.jstatic_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER CollidableDestroyableDamageableLayer.jset_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER)

(defvar CollidableDestroyableDamageableLayer.jcell_READYFOREXPLOSION :jnone)
(defun CollidableDestroyableDamageableLayer.jstatic_READYFOREXPLOSION ()
  (when (eq CollidableDestroyableDamageableLayer.jcell_READYFOREXPLOSION :jnone) (setq CollidableDestroyableDamageableLayer.jcell_READYFOREXPLOSION nil) (setq CollidableDestroyableDamageableLayer.jcell_READYFOREXPLOSION "ReadyForExplosion: "))
  CollidableDestroyableDamageableLayer.jcell_READYFOREXPLOSION)
(defun CollidableDestroyableDamageableLayer.jset_READYFOREXPLOSION (value) (setq CollidableDestroyableDamageableLayer.jcell_READYFOREXPLOSION value))
(gv-define-simple-setter CollidableDestroyableDamageableLayer.jstatic_READYFOREXPLOSION CollidableDestroyableDamageableLayer.jset_READYFOREXPLOSION)

    
(defun CollidableDestroyableDamageableLayer.jm_getNullInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (CollidableDestroyableDamageableLayer.jstatic_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (CollidableDestroyableDamageableLayer.jstatic_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER) (CollidableDestroyableDamageableLayer.jnew_4 (slot-value (BasicGroupFactory.jm_getInstance_0) 'f_NONE_ARRAY) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (RectangleFactory.jstatic_SINGLETON) (ViewPositionBase.jstatic_NULL_VIEW_POSITION)))))
        (cl-return-from jreturn (CollidableDestroyableDamageableLayer.jstatic_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER)))))

    
(defun CollidableDestroyableDamageableLayer.jnew_4 (l_groupInterface l_name l_layerInfo l_viewPosition)
  (let ((this (make-instance 'CollidableDestroyableDamageableLayer)))
    (CollidableDestroyableDamageableLayer.jinit_4 this l_groupInterface l_name l_layerInfo l_viewPosition)
    this))

(defun CollidableDestroyableDamageableLayer.jinit_4 (this l_groupInterface l_name l_layerInfo l_viewPosition)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CollidableCompositeLayer" 4 this l_name l_layerInfo l_viewPosition (CollidableNeverCollideBehaviorFactory.jm_getInstance_0))
    
    
    
    
    
    
    
    (setf (slot-value this 'f_partInterfaceArrayP) (PartInterfaceUtil.jm_getZeroArray_0))
    
    (setf (slot-value this 'f_allBinaryGameLayerManagerP) (AllBinaryGameLayerManager.jm_getNullInstance_0))
    (setf (slot-value this 'f_isDraggable) nil)
    (setf (slot-value this 'f_isDragged) nil)
    (setf (slot-value this 'f_isDropped) nil) nil)
        (setf (JR.lexicalField this 'f_initWidth) (jm_getWidth_0 l_layerInfo))
        (setf (JR.lexicalField this 'f_initHeight) (jm_getHeight_0 l_layerInfo))
        (setf (JR.lexicalField this 'f_groupInterface) l_groupInterface)
        (setf (JR.lexicalField this 'f_pickupBehavior) (PickupBehavior.jm_getNullInstance_0))))
  this)

    
(unless (fboundp 'jm_initPosition_0) (cl-defgeneric jm_initPosition_0 (this)))
(cl-defmethod jm_initPosition_0 ((this CollidableDestroyableDamageableLayer))
  (let ()
    (cl-block jreturn
        (jm_setPosition_3 this (JR.lexicalField this 'f_initX) (JR.lexicalField this 'f_initY) (JR.lexicalField this 'f_initZ)))))

    
(unless (fboundp 'jm_initPositionXYZ_3) (cl-defgeneric jm_initPositionXYZ_3 (this p1 p2 p3)))
(cl-defmethod jm_initPositionXYZ_3 ((this CollidableDestroyableDamageableLayer) l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_initX) l_x)
        (setf (JR.lexicalField this 'f_initY) l_y)
        (setf (JR.lexicalField this 'f_initZ) l_z))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this CollidableDestroyableDamageableLayer) l_graphics)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote CollidableCompositeLayer) (function jm_paint_1) this l_graphics))))

    
(unless (fboundp 'jm_damage_2) (cl-defgeneric jm_damage_2 (this p1 p2)))
(cl-defmethod jm_damage_2 ((this CollidableDestroyableDamageableLayer) l_damage l_damageType)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_getDamage_1) (cl-defgeneric jm_getDamage_1 (this p1)))
(cl-defmethod jm_getDamage_1 ((this CollidableDestroyableDamageableLayer) l_damageType)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_isDestroyed_0) (cl-defgeneric jm_isDestroyed_0 (this)))
(cl-defmethod jm_isDestroyed_0 ((this CollidableDestroyableDamageableLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_getGroupInterface_0) (cl-defgeneric jm_getGroupInterface_0 (this)))
(cl-defmethod jm_getGroupInterface_0 ((this CollidableDestroyableDamageableLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_groupInterface)))))

    
(unless (fboundp 'jm_setGroupInterface_1) (cl-defgeneric jm_setGroupInterface_1 (this p1)))
(cl-defmethod jm_setGroupInterface_1 ((this CollidableDestroyableDamageableLayer) l_teamInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_groupInterface) l_teamInterface))))

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (cl-defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(cl-defmethod jm_setAllBinaryGameLayerManager_1 ((this CollidableDestroyableDamageableLayer) l_allBinaryGameLayerManager)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_allBinaryGameLayerManagerP) l_allBinaryGameLayerManager)
        (if (null (JR.lexicalField this 'f_allBinaryGameLayerManagerP))
            (progn
            (JR.throw (JR.newException "RuntimeException")))))))

    
(unless (fboundp 'jm_isReadyForExplosion_0) (cl-defgeneric jm_isReadyForExplosion_0 (this)))
(cl-defmethod jm_isReadyForExplosion_0 ((this CollidableDestroyableDamageableLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_readyForExplosion)))))

    
(unless (fboundp 'jm_setReadyForExplosion_1) (cl-defgeneric jm_setReadyForExplosion_1 (this p1)))
(cl-defmethod jm_setReadyForExplosion_1 ((this CollidableDestroyableDamageableLayer) l_isReadyForExplosion)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_readyForExplosion) l_isReadyForExplosion))))

    
(unless (fboundp 'jm_getInitWidth_0) (cl-defgeneric jm_getInitWidth_0 (this)))
(cl-defmethod jm_getInitWidth_0 ((this CollidableDestroyableDamageableLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_initWidth)))))

    
(unless (fboundp 'jm_getInitHeight_0) (cl-defgeneric jm_getInitHeight_0 (this)))
(cl-defmethod jm_getInitHeight_0 ((this CollidableDestroyableDamageableLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_initHeight)))))

    
(unless (fboundp 'jm_getInitX_0) (cl-defgeneric jm_getInitX_0 (this)))
(cl-defmethod jm_getInitX_0 ((this CollidableDestroyableDamageableLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_initX)))))

    
(unless (fboundp 'jm_getInitY_0) (cl-defgeneric jm_getInitY_0 (this)))
(cl-defmethod jm_getInitY_0 ((this CollidableDestroyableDamageableLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_initY)))))

    
(unless (fboundp 'jm_up_0) (cl-defgeneric jm_up_0 (this)))
(cl-defmethod jm_up_0 ((this CollidableDestroyableDamageableLayer))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_down_0) (cl-defgeneric jm_down_0 (this)))
(cl-defmethod jm_down_0 ((this CollidableDestroyableDamageableLayer))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_right_0) (cl-defgeneric jm_right_0 (this)))
(cl-defmethod jm_right_0 ((this CollidableDestroyableDamageableLayer))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_left_0) (cl-defgeneric jm_left_0 (this)))
(cl-defmethod jm_left_0 ((this CollidableDestroyableDamageableLayer))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_strafeLeft_0) (cl-defgeneric jm_strafeLeft_0 (this)))
(cl-defmethod jm_strafeLeft_0 ((this CollidableDestroyableDamageableLayer))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_strafeRight_0) (cl-defgeneric jm_strafeRight_0 (this)))
(cl-defmethod jm_strafeRight_0 ((this CollidableDestroyableDamageableLayer))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_fire_2) (cl-defgeneric jm_fire_2 (this p1 p2)))
(cl-defmethod jm_fire_2 ((this CollidableDestroyableDamageableLayer) l_layerManager l_gameKeyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_special1_2) (cl-defgeneric jm_special1_2 (this p1 p2)))
(cl-defmethod jm_special1_2 ((this CollidableDestroyableDamageableLayer) l_layerManager l_gameKeyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_special2_2) (cl-defgeneric jm_special2_2 (this p1 p2)))
(cl-defmethod jm_special2_2 ((this CollidableDestroyableDamageableLayer) l_layerManager l_gameKeyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_special3_2) (cl-defgeneric jm_special3_2 (this p1 p2)))
(cl-defmethod jm_special3_2 ((this CollidableDestroyableDamageableLayer) l_layerManager l_gameKeyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_special4_2) (cl-defgeneric jm_special4_2 (this p1 p2)))
(cl-defmethod jm_special4_2 ((this CollidableDestroyableDamageableLayer) l_layerManager l_gameKeyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_special5_2) (cl-defgeneric jm_special5_2 (this p1 p2)))
(cl-defmethod jm_special5_2 ((this CollidableDestroyableDamageableLayer) l_layerManager l_gameKeyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_upAnalog_1) (cl-defgeneric jm_upAnalog_1 (this p1)))
(cl-defmethod jm_upAnalog_1 ((this CollidableDestroyableDamageableLayer) l_yAnalogValue)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_downAnalog_1) (cl-defgeneric jm_downAnalog_1 (this p1)))
(cl-defmethod jm_downAnalog_1 ((this CollidableDestroyableDamageableLayer) l_yAnalogValue)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_rightAnalog_1) (cl-defgeneric jm_rightAnalog_1 (this p1)))
(cl-defmethod jm_rightAnalog_1 ((this CollidableDestroyableDamageableLayer) l_xAnalogValue)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_leftAnalog_1) (cl-defgeneric jm_leftAnalog_1 (this p1)))
(cl-defmethod jm_leftAnalog_1 ((this CollidableDestroyableDamageableLayer) l_xAnalogValue)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_rightTrigger_3) (cl-defgeneric jm_rightTrigger_3 (this p1 p2 p3)))
(cl-defmethod jm_rightTrigger_3 ((this CollidableDestroyableDamageableLayer) l_layerManager l_gameKeyEvent l_xAnalogValue)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_leftTrigger_3) (cl-defgeneric jm_leftTrigger_3 (this p1 p2 p3)))
(cl-defmethod jm_leftTrigger_3 ((this CollidableDestroyableDamageableLayer) l_layerManager l_gameKeyEvent l_xAnalogValue)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onDestroyed_1) (cl-defgeneric jm_onDestroyed_1 (this p1)))
(cl-defmethod jm_onDestroyed_1 ((this CollidableDestroyableDamageableLayer) l_destroyedEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getPickupBehavior_0) (cl-defgeneric jm_getPickupBehavior_0 (this)))
(cl-defmethod jm_getPickupBehavior_0 ((this CollidableDestroyableDamageableLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_pickupBehavior)))))

    
(unless (fboundp 'jm_setPickupBehavior_1) (cl-defgeneric jm_setPickupBehavior_1 (this p1)))
(cl-defmethod jm_setPickupBehavior_1 ((this CollidableDestroyableDamageableLayer) l_pickupBehavior)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_pickupBehavior) l_pickupBehavior))))

    
(unless (fboundp 'jm_addPart_1) (cl-defgeneric jm_addPart_1 (this p1)))
(cl-defmethod jm_addPart_1 ((this CollidableDestroyableDamageableLayer) l_pickedUpLayerInterfaceFactoryInterface)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setPartInterfaceArray_1) (cl-defgeneric jm_setPartInterfaceArray_1 (this p1)))
(cl-defmethod jm_setPartInterfaceArray_1 ((this CollidableDestroyableDamageableLayer) l_partInterfaceArray)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_partInterfaceArrayP) l_partInterfaceArray))))

    
(unless (fboundp 'jm_getPartInterfaceArray_0) (cl-defgeneric jm_getPartInterfaceArray_0 (this)))
(cl-defmethod jm_getPartInterfaceArray_0 ((this CollidableDestroyableDamageableLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_partInterfaceArrayP)))))

    
(unless (fboundp 'jm_toStringAppend_1) (cl-defgeneric jm_toStringAppend_1 (this p1)))
(cl-defmethod jm_toStringAppend_1 ((this CollidableDestroyableDamageableLayer) l_stringBuffer)
  (if (or (and l_stringBuffer (with-no-warnings (cl-next-method-p)) (cl-find-class 'StringMaker) (not (JR.instanceOf l_stringBuffer 'StringMaker)))) (cl-call-next-method)
  (let (l_commonSeps l_positionStrings l_groupInterfaceArray l_size l_index l_pickupBehavior)
    (cl-block jreturn
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (setf l_positionStrings (PositionStrings.jm_getInstance_0))
        (JR.superCall (quote CollidableCompositeLayer) (function jm_toStringAppend_1) this l_stringBuffer)
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE))
        (setf l_groupInterfaceArray (jm_getGroupInterface_0 this))
        (setf l_size (length l_groupInterfaceArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_append_1 l_stringBuffer (JR.toString (aref l_groupInterfaceArray l_index)))
            (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_COMMA)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_pickupBehavior (jm_getPickupBehavior_0 this))
        (if (not (null l_pickupBehavior))
            (progn
            (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE))
            (jm_append_1 l_stringBuffer (jm_toString_0 l_pickupBehavior))))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer (CollidableDestroyableDamageableLayer.jstatic_READYFOREXPLOSION))
        (jm_appendboolean_1 l_stringBuffer (JR.lexicalField this 'f_readyForExplosion))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value l_positionStrings 'f_X_LABEL))
        (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_initX))
        (jm_append_1 l_stringBuffer (slot-value l_positionStrings 'f_Y_LABEL))
        (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_initX))
        (jm_append_1 l_stringBuffer (slot-value l_positionStrings 'f_Z_LABEL))
        (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_initZ))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this CollidableDestroyableDamageableLayer))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_toStringAppend_1 this l_stringBuffer)
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "CollidableDestroyableDamageableLayer" "CollidableCompositeLayer")
(JR.inheritStatics "CollidableDestroyableDamageableLayer" "DestroyableInterface")
(JR.inheritStatics "CollidableDestroyableDamageableLayer" "DamageableInterface")
(JR.inheritStatics "CollidableDestroyableDamageableLayer" "PickupCompositeInterface")
(JR.inheritStatics "CollidableDestroyableDamageableLayer" "SpecialGameInputInterface")


(JR.classPackage "CollidableDestroyableDamageableLayer" "org.allbinary.game.layer.special")

