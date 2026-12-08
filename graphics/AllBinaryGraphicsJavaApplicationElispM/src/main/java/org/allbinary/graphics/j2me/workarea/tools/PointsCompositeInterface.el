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
;;;; package org.allbinary.graphics.j2me.workarea.tools

(defclass PointsCompositeInterface (JObject)
  ())

(defun PointsCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'PointsCompositeInterface)))
    (PointsCompositeInterface.jinit_0 this)
    this))

(defun PointsCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getPointsInterface_0) (cl-defgeneric jm_getPointsInterface_0 (this)))
(cl-defmethod jm_getPointsInterface_0 ((this PointsCompositeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPointsInterface")))


(JR.classPackage "PointsCompositeInterface" "org.allbinary.graphics.j2me.workarea.tools")

