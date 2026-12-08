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

(defclass PickupBehavior (JObject)
  ((f_logUtil :initform nil)
   (f_countedIndex :initform 0)
   (f_ownerLayerInterface :initform nil)))

(JR.registerInterfaces (quote PickupBehavior) (quote (PickupBehaviorInterface )))

(defvar PickupBehavior.jcell_NULL_PICKUP_BEHAVIOR :jnone)
(defun PickupBehavior.jstatic_NULL_PICKUP_BEHAVIOR ()
  (when (eq PickupBehavior.jcell_NULL_PICKUP_BEHAVIOR :jnone) (setq PickupBehavior.jcell_NULL_PICKUP_BEHAVIOR nil) (setq PickupBehavior.jcell_NULL_PICKUP_BEHAVIOR (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  PickupBehavior.jcell_NULL_PICKUP_BEHAVIOR)
(defun PickupBehavior.jset_NULL_PICKUP_BEHAVIOR (value) (setq PickupBehavior.jcell_NULL_PICKUP_BEHAVIOR value))
(gv-define-simple-setter PickupBehavior.jstatic_NULL_PICKUP_BEHAVIOR PickupBehavior.jset_NULL_PICKUP_BEHAVIOR)

    
(defun PickupBehavior.jm_getNullInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (PickupBehavior.jstatic_NULL_PICKUP_BEHAVIOR) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (PickupBehavior.jstatic_NULL_PICKUP_BEHAVIOR) (PickupBehavior.jnew_2 (CollidableCompositeLayer.jm_getNullInstance_0) 0))))
        (cl-return-from jreturn (PickupBehavior.jstatic_NULL_PICKUP_BEHAVIOR)))))

    
(defun PickupBehavior.jnew_2 (l_ownerLayerInterface l_countedIndex)
  (let ((this (make-instance 'PickupBehavior)))
    (PickupBehavior.jinit_2 this l_ownerLayerInterface l_countedIndex)
    this))

(defun PickupBehavior.jinit_2 (this l_ownerLayerInterface l_countedIndex)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ownerLayerInterface) l_ownerLayerInterface)
        (setf (JR.lexicalField this 'f_countedIndex) l_countedIndex)))
  this)

    
(unless (fboundp 'jm_doPickup_1) (cl-defgeneric jm_doPickup_1 (this p1)))
(cl-defmethod jm_doPickup_1 ((this PickupBehavior) l_pickupProcessorInterface)
  (let (l_healthInterfaceCompositeInterface l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_healthInterfaceCompositeInterface (JR.lexicalField this 'f_ownerLayerInterface))
            (if (jm_isAlive_0 (jm_getHealthInterface_0 l_healthInterfaceCompositeInterface))
                (progn
                (jm_process_1 l_pickupProcessorInterface (JR.lexicalField this 'f_ownerLayerInterface))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "doPickup" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_doPickupLayer_1) (cl-defgeneric jm_doPickupLayer_1 (this p1)))
(cl-defmethod jm_doPickupLayer_1 ((this PickupBehavior) l_pickupLayerInterface)
  (let (l_pickedUpLayerInterfaceFactoryInterface l_pickedUpLayerType l_pickedUpLayerTypeFactory l_pickupProcessorInterface l_collidableDestroyableDamageableLayer l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_pickedUpLayerInterfaceFactoryInterface (jm_getPickedUpLayerInterfaceFactoryInterface_0 l_pickupLayerInterface))
            (setf l_pickedUpLayerType (jm_getPickedUpLayerType_0 l_pickedUpLayerInterfaceFactoryInterface))
            (setf l_pickedUpLayerTypeFactory (PickedUpLayerTypeFactory.jm_getInstance_0))
            (if (or (or (or (eq l_pickedUpLayerType (slot-value l_pickedUpLayerTypeFactory 'f_BEAM)) (eq l_pickedUpLayerType (slot-value l_pickedUpLayerTypeFactory 'f_MINE))) (eq l_pickedUpLayerType (slot-value l_pickedUpLayerTypeFactory 'f_PROJECTILE))) (eq l_pickedUpLayerType (slot-value l_pickedUpLayerTypeFactory 'f_ENHANCEMENT)))
                (progn
                (jm_add_1 this l_pickedUpLayerInterfaceFactoryInterface))
                (if (eq (jm_getPickedUpLayerType_0 l_pickedUpLayerInterfaceFactoryInterface) (slot-value l_pickedUpLayerTypeFactory 'f_PART))
                (progn
                (setf l_collidableDestroyableDamageableLayer (JR.lexicalField this 'f_ownerLayerInterface))
                (jm_addPart_1 l_collidableDestroyableDamageableLayer l_pickedUpLayerInterfaceFactoryInterface))
                (if (eq l_pickedUpLayerType (slot-value l_pickedUpLayerTypeFactory 'f_NONE))
                (progn
                nil)
                (progn
                (setf l_pickupProcessorInterface l_pickedUpLayerInterfaceFactoryInterface)
                (jm_doPickup_1 this l_pickupProcessorInterface)))))
            (jm_setPickedUp_0 l_pickupLayerInterface)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_putOE_4 (slot-value l_commonStrings 'f_EXCEPTION) this "doPickup" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this PickupBehavior) l_countedPickedUpLayerInterfaceFactoryInterface)
  (let (l_partIndex)
    (cl-block jreturn
        (setf l_partIndex (JR.i32 (+ (jm_getId_0 l_countedPickedUpLayerInterfaceFactoryInterface) (JR.lexicalField this 'f_countedIndex))))
        (jm_addAt_2 this l_countedPickedUpLayerInterfaceFactoryInterface l_partIndex))))

    
(unless (fboundp 'jm_addAt_2) (cl-defgeneric jm_addAt_2 (this p1 p2)))
(cl-defmethod jm_addAt_2 ((this PickupBehavior) l_countedPickedUpLayerInterfaceFactoryInterface l_partIndex)
  (let (l_collidableDestroyableDamageableLayer l_countedLayerInterfaceFactory)
    (cl-block jreturn
        (setf l_collidableDestroyableDamageableLayer (JR.lexicalField this 'f_ownerLayerInterface))
        (setf l_countedLayerInterfaceFactory (aref (jm_getPartInterfaceArray_0 l_collidableDestroyableDamageableLayer) l_partIndex))
        (jm_setTotal_1 l_countedLayerInterfaceFactory (JR.i32 (+ (jm_getTotal_0 l_countedLayerInterfaceFactory) (jm_getTotal_0 l_countedPickedUpLayerInterfaceFactoryInterface)))))))

    
(unless (fboundp 'jm_getFirstAvailableCountedLayerInterfaceFactory_1) (cl-defgeneric jm_getFirstAvailableCountedLayerInterfaceFactory_1 (this p1)))
(cl-defmethod jm_getFirstAvailableCountedLayerInterfaceFactory_1 ((this PickupBehavior) l_pickedUpLayerTypeArray)
  (let (l_collidableDestroyableDamageableLayer l_partInterfaceArray l_size l_nextCountedLayerInterfaceFactory l_countedPickedUpLayerInterfaceFactory l_index2 l_index)
    (cl-block jreturn
        (setf l_collidableDestroyableDamageableLayer (JR.lexicalField this 'f_ownerLayerInterface))
        (setf l_partInterfaceArray (jm_getPartInterfaceArray_0 l_collidableDestroyableDamageableLayer))
        (setf l_size (length l_partInterfaceArray))
        (setf l_nextCountedLayerInterfaceFactory nil)
        (setf l_countedPickedUpLayerInterfaceFactory nil)
        (progn
            (setf l_index (JR.lexicalField this 'f_countedIndex))
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_nextCountedLayerInterfaceFactory (aref (jm_getPartInterfaceArray_0 l_collidableDestroyableDamageableLayer) l_index))
            (setf l_countedPickedUpLayerInterfaceFactory (jm_getCountedPickedUpLayerInterfaceFactory_0 l_nextCountedLayerInterfaceFactory))
            (progn
                (setf l_index2 (length l_pickedUpLayerTypeArray))
                (cl-block jbreak (while (>= (setf l_index2 (JR.i32 (- l_index2 1))) 0)
                    (cl-block jcontinue
                (if (eq (jm_getPickedUpLayerType_0 l_countedPickedUpLayerInterfaceFactory) (aref l_pickedUpLayerTypeArray l_index2))
                    (progn
                    (if (> (jm_getTotal_0 l_nextCountedLayerInterfaceFactory) 0)
                        (progn
                        (cl-return-from jreturn l_nextCountedLayerInterfaceFactory))))))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (CountedLayerInterfaceFactoryPart.jstatic_NULL_COUNTED_LAYER_INTERFACE_FACTORY)))))

    
(unless (fboundp 'jm_getCountedLayerInterfaceFactoryForSlot_1) (cl-defgeneric jm_getCountedLayerInterfaceFactoryForSlot_1 (this p1)))
(cl-defmethod jm_getCountedLayerInterfaceFactoryForSlot_1 ((this PickupBehavior) l_slotIndex)
  (let (l_currentSlot l_collidableDestroyableDamageableLayer l_partInterfaceArray l_size l_nextCountedLayerInterfaceFactory l_index)
    (cl-block jreturn
        (setf l_currentSlot 0)
        (setf l_collidableDestroyableDamageableLayer (JR.lexicalField this 'f_ownerLayerInterface))
        (setf l_partInterfaceArray (jm_getPartInterfaceArray_0 l_collidableDestroyableDamageableLayer))
        (setf l_size (length l_partInterfaceArray))
        (setf l_nextCountedLayerInterfaceFactory nil)
        (progn
            (setf l_index (JR.lexicalField this 'f_countedIndex))
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_nextCountedLayerInterfaceFactory (aref (jm_getPartInterfaceArray_0 l_collidableDestroyableDamageableLayer) l_index))
            (if (> (jm_getTotal_0 l_nextCountedLayerInterfaceFactory) 0)
                (progn
                (if (= l_currentSlot l_slotIndex)
                    (progn
                    (cl-return-from jreturn l_nextCountedLayerInterfaceFactory))
                    (progn
                    (setf l_currentSlot (JR.i32 (+ l_currentSlot 1))))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (CountedLayerInterfaceFactoryPart.jstatic_NULL_COUNTED_LAYER_INTERFACE_FACTORY)))))

    
(unless (fboundp 'jm_getCountedIndex_0) (cl-defgeneric jm_getCountedIndex_0 (this)))
(cl-defmethod jm_getCountedIndex_0 ((this PickupBehavior))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_countedIndex)))))
(JR.inheritStatics "PickupBehavior" "PickupBehaviorInterface")


(JR.classPackage "PickupBehavior" "org.allbinary.game.layer.pickup")

