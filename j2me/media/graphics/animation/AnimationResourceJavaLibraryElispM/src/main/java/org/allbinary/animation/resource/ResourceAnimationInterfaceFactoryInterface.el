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
;;;; package org.allbinary.animation.resource

(defclass ResourceAnimationInterfaceFactoryInterface (JObject)
  ())

(defun ResourceAnimationInterfaceFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'ResourceAnimationInterfaceFactoryInterface)))
    (ResourceAnimationInterfaceFactoryInterface.jinit_0 this)
    this))

(defun ResourceAnimationInterfaceFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getBasicAnimationInterfaceFactoryInstance_1) (cl-defgeneric jm_getBasicAnimationInterfaceFactoryInstance_1 (this p1)))
(cl-defmethod jm_getBasicAnimationInterfaceFactoryInstance_1 ((this ResourceAnimationInterfaceFactoryInterface) l_resource)
  (JR.throw (JR.newException "AbstractMethodError" "getBasicAnimationInterfaceFactoryInstance")))


(JR.classPackage "ResourceAnimationInterfaceFactoryInterface" "org.allbinary.animation.resource")

