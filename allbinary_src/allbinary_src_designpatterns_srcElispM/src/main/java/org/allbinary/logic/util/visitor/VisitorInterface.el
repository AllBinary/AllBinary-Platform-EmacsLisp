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
;;;; package org.allbinary.logic.util.visitor

(defclass VisitorInterface (JObject)
  ())

(defun VisitorInterface.jnew_0 ()
  (let ((this (make-instance 'VisitorInterface)))
    (VisitorInterface.jinit_0 this)
    this))

(defun VisitorInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this VisitorInterface) l_anyType)
  (JR.throw (JR.newException "AbstractMethodError" "visit")))


(JR.classPackage "VisitorInterface" "org.allbinary.logic.util.visitor")

