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

(defclass PointsInterface (JObject)
  ())

(defun PointsInterface.jnew_0 ()
  (let ((this (make-instance 'PointsInterface)))
    (PointsInterface.jinit_0 this)
    this))

(defun PointsInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getPoints_0) (cl-defgeneric jm_getPoints_0 (this)))
(cl-defmethod jm_getPoints_0 ((this PointsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPoints")))

    
(unless (fboundp 'jm_addPoints_1) (cl-defgeneric jm_addPoints_1 (this p1)))
(cl-defmethod jm_addPoints_1 ((this PointsInterface) l_vector)
  (JR.throw (JR.newException "AbstractMethodError" "addPoints")))


(JR.classPackage "PointsInterface" "org.allbinary.graphics.j2me.workarea.tools")

