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

(defclass FeatureResourceAnimationInterfaceFactoryInterface (JObject)
  ())

(JR.registerInterfaces (quote FeatureResourceAnimationInterfaceFactoryInterface) (quote (ResourceAnimationInterfaceFactoryInterface RectangleResourceFactoryInterface GameFeatureControlledInterface )))

(defun FeatureResourceAnimationInterfaceFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'FeatureResourceAnimationInterfaceFactoryInterface)))
    (FeatureResourceAnimationInterfaceFactoryInterface.jinit_0 this)
    this))

(defun FeatureResourceAnimationInterfaceFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getHashtable_0) (cl-defgeneric jm_getHashtable_0 (this)))
(cl-defmethod jm_getHashtable_0 ((this FeatureResourceAnimationInterfaceFactoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getHashtable")))
(JR.inheritStatics "FeatureResourceAnimationInterfaceFactoryInterface" "ResourceAnimationInterfaceFactoryInterface")
(JR.inheritStatics "FeatureResourceAnimationInterfaceFactoryInterface" "RectangleResourceFactoryInterface")
(JR.inheritStatics "FeatureResourceAnimationInterfaceFactoryInterface" "GameFeatureControlledInterface")


(JR.classPackage "FeatureResourceAnimationInterfaceFactoryInterface" "org.allbinary.animation.resource")

