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

(defclass CountedPickedUpLayerInterfaceFactory (PickedUpLayerInterfaceFactory)
  ((f_id :initform 0)))

(JR.registerInterfaces (quote CountedPickedUpLayerInterfaceFactory) (quote (CountedPickedUpLayerInterfaceFactoryInterface )))

(defvar CountedPickedUpLayerInterfaceFactory.jcell_NULL_COUNTED_PICKUP_LAYER_FACTORY :jnone)
(defun CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY ()
  (when (eq CountedPickedUpLayerInterfaceFactory.jcell_NULL_COUNTED_PICKUP_LAYER_FACTORY :jnone) (setq CountedPickedUpLayerInterfaceFactory.jcell_NULL_COUNTED_PICKUP_LAYER_FACTORY nil) (setq CountedPickedUpLayerInterfaceFactory.jcell_NULL_COUNTED_PICKUP_LAYER_FACTORY (CountedPickedUpLayerInterfaceFactory.jnew_3 (slot-value (PickedUpLayerTypeFactory.jm_getInstance_0) 'f_NONE) (IconLayer.jstatic_NULL_ICON_LAYER) (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0))))
  CountedPickedUpLayerInterfaceFactory.jcell_NULL_COUNTED_PICKUP_LAYER_FACTORY)
(defun CountedPickedUpLayerInterfaceFactory.jset_NULL_COUNTED_PICKUP_LAYER_FACTORY (value) (setq CountedPickedUpLayerInterfaceFactory.jcell_NULL_COUNTED_PICKUP_LAYER_FACTORY value))
(gv-define-simple-setter CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY CountedPickedUpLayerInterfaceFactory.jset_NULL_COUNTED_PICKUP_LAYER_FACTORY)

    
(defun CountedPickedUpLayerInterfaceFactory.jnew_3 (l_pickeUpLayerType l_iconLayer l_animationInterface)
  (let ((this (make-instance 'CountedPickedUpLayerInterfaceFactory)))
    (CountedPickedUpLayerInterfaceFactory.jinit_3 this l_pickeUpLayerType l_iconLayer l_animationInterface)
    this))

(defun CountedPickedUpLayerInterfaceFactory.jinit_3 (this l_pickeUpLayerType l_iconLayer l_animationInterface)
  (let (l_list)
    (cl-block jreturn
        (progn (JR.superInit "PickedUpLayerInterfaceFactory" 3 this l_pickeUpLayerType l_iconLayer l_animationInterface)
     nil)
        (setf l_list (jm_getList_0 (CountedPickedUpLayerInterfaceFactoryPool.jm_getInstance_0)))
        (setf (JR.lexicalField this 'f_id) (jm_size_0 l_list))
        (jm_add_1 l_list this)))
  this)

    
(unless (fboundp 'jm_getNextInstance_4) (cl-defgeneric jm_getNextInstance_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getNextInstance_4 ((this CountedPickedUpLayerInterfaceFactory) l_hashtable l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (CommonStrings.jm_getInstance_0) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_getTotal_0) (cl-defgeneric jm_getTotal_0 (this)))
(cl-defmethod jm_getTotal_0 ((this CountedPickedUpLayerInterfaceFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this CountedPickedUpLayerInterfaceFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_id)))))
(JR.inheritStatics "CountedPickedUpLayerInterfaceFactory" "PickedUpLayerInterfaceFactory")
(JR.inheritStatics "CountedPickedUpLayerInterfaceFactory" "CountedPickedUpLayerInterfaceFactoryInterface")


(JR.classPackage "CountedPickedUpLayerInterfaceFactory" "org.allbinary.game.layer.pickup")

