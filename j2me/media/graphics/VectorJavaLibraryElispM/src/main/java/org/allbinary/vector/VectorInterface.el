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
;;;; package org.allbinary.vector

(defclass VectorInterface (JObject)
  ())

(defun VectorInterface.jnew_0 ()
  (let ((this (make-instance 'VectorInterface)))
    (VectorInterface.jinit_0 this)
    this))

(defun VectorInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getPoints_1) (cl-defgeneric jm_getPoints_1 (this p1)))
(cl-defmethod jm_getPoints_1 ((this VectorInterface) l_frame)
  (JR.throw (JR.newException "AbstractMethodError" "getPoints")))

    
(unless (fboundp 'jm_setPoints_1) (cl-defgeneric jm_setPoints_1 (this p1)))
(cl-defmethod jm_setPoints_1 ((this VectorInterface) l_currentPoints)
  (JR.throw (JR.newException "AbstractMethodError" "setPoints")))


(JR.classPackage "VectorInterface" "org.allbinary.vector")

