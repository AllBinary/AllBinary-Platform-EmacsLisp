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
;;;; package org.allbinary.logic.visual.transform.info

(defclass CompositeTransformInfoInterface (JObject)
  ())

(defun CompositeTransformInfoInterface.jnew_0 ()
  (let ((this (make-instance 'CompositeTransformInfoInterface)))
    (CompositeTransformInfoInterface.jinit_0 this)
    this))

(defun CompositeTransformInfoInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this CompositeTransformInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTransformInfoInterface")))


(JR.classPackage "CompositeTransformInfoInterface" "org.allbinary.logic.visual.transform.info")

