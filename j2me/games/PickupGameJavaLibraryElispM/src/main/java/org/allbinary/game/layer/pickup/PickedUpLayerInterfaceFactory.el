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

(defclass PickedUpLayerInterfaceFactory (PickedUpLayerInterfaceFactoryBase)
  ((f_pickedUpLayerType :initform nil)
   (f_iconLayer :initform nil)
   (f_animationInterface :initform nil)))

    
(defun PickedUpLayerInterfaceFactory.jnew_3 (l_pickeUpLayerType l_iconLayer l_animationInterface)
  (let ((this (make-instance 'PickedUpLayerInterfaceFactory)))
    (PickedUpLayerInterfaceFactory.jinit_3 this l_pickeUpLayerType l_iconLayer l_animationInterface)
    this))

(defun PickedUpLayerInterfaceFactory.jinit_3 (this l_pickeUpLayerType l_iconLayer l_animationInterface)
  (JR.superInit "PickedUpLayerInterfaceFactoryBase" 0 this)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_pickedUpLayerType) l_pickeUpLayerType)
        (setf (JR.lexicalField this 'f_animationInterface) l_animationInterface)
        (setf (JR.lexicalField this 'f_iconLayer) l_iconLayer)))
  this)

    
(unless (fboundp 'jm_getIconLayer_0) (cl-defgeneric jm_getIconLayer_0 (this)))
(cl-defmethod jm_getIconLayer_0 ((this PickedUpLayerInterfaceFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_iconLayer)))))

    
(unless (fboundp 'jm_getAnimationInterface_0) (cl-defgeneric jm_getAnimationInterface_0 (this)))
(cl-defmethod jm_getAnimationInterface_0 ((this PickedUpLayerInterfaceFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_animationInterface)))))

    
(unless (fboundp 'jm_getPickedUpLayerType_0) (cl-defgeneric jm_getPickedUpLayerType_0 (this)))
(cl-defmethod jm_getPickedUpLayerType_0 ((this PickedUpLayerInterfaceFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_pickedUpLayerType)))))
(JR.inheritStatics "PickedUpLayerInterfaceFactory" "PickedUpLayerInterfaceFactoryBase")


(JR.classPackage "PickedUpLayerInterfaceFactory" "org.allbinary.game.layer.pickup")

