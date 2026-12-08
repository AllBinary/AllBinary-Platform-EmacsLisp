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
;;;; package org.allbinary.layer

(defclass LayerInterfaceVisitor (JObject)
  ())

(defun LayerInterfaceVisitor.jnew_0 ()
  (let ((this (make-instance 'LayerInterfaceVisitor)))
    (LayerInterfaceVisitor.jinit_0 this)
    this))

(defun LayerInterfaceVisitor.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this LayerInterfaceVisitor) l_layerInterface)
  (JR.throw (JR.newException "AbstractMethodError" "visit")))


(JR.classPackage "LayerInterfaceVisitor" "org.allbinary.layer")

