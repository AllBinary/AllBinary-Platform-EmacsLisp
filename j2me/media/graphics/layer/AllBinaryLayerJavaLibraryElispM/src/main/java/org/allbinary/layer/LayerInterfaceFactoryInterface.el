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

(defclass LayerInterfaceFactoryInterface (JObject)
  ())

(defun LayerInterfaceFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'LayerInterfaceFactoryInterface)))
    (LayerInterfaceFactoryInterface.jinit_0 this)
    this))

(defun LayerInterfaceFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getNextInstance_4) (cl-defgeneric jm_getNextInstance_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getNextInstance_4 ((this LayerInterfaceFactoryInterface) l_hashtable l_x l_y l_z)
  (JR.throw (JR.newException "AbstractMethodError" "getNextInstance")))


(JR.classPackage "LayerInterfaceFactoryInterface" "org.allbinary.layer")

