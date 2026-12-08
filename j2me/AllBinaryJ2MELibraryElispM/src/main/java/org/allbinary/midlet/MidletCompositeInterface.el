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
;;;; package org.allbinary.midlet

(defclass MidletCompositeInterface (JObject)
  ())

(defun MidletCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'MidletCompositeInterface)))
    (MidletCompositeInterface.jinit_0 this)
    this))

(defun MidletCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setMidlet_1) (cl-defgeneric jm_setMidlet_1 (this p1)))
(cl-defmethod jm_setMidlet_1 ((this MidletCompositeInterface) l_midlet)
  (JR.throw (JR.newException "AbstractMethodError" "setMidlet")))

    
(unless (fboundp 'jm_getMidlet_0) (cl-defgeneric jm_getMidlet_0 (this)))
(cl-defmethod jm_getMidlet_0 ((this MidletCompositeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMidlet")))

    
(unless (fboundp 'jm_getDisplayable_0) (cl-defgeneric jm_getDisplayable_0 (this)))
(cl-defmethod jm_getDisplayable_0 ((this MidletCompositeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDisplayable")))


(JR.classPackage "MidletCompositeInterface" "org.allbinary.midlet")

