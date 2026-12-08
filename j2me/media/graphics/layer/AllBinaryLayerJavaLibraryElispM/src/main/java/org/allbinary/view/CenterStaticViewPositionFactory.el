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
;;;; package org.allbinary.view

(defclass CenterStaticViewPositionFactory (JObject)
  ())

    
(defun CenterStaticViewPositionFactory.jnew_0 ()
  (let ((this (make-instance 'CenterStaticViewPositionFactory)))
    (CenterStaticViewPositionFactory.jinit_0 this)
    this))

(defun CenterStaticViewPositionFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this CenterStaticViewPositionFactory) l_z)
  (let (l_displayInfoSingleton)
    (cl-block jreturn
        (setf l_displayInfoSingleton (DisplayInfoSingleton.jm_getInstance_0))
        (cl-return-from jreturn (StaticViewPosition.jnew_3 (ash (jm_getLastWidth_0 l_displayInfoSingleton) (- (logand 1 31))) (ash (jm_getLastHeight_0 l_displayInfoSingleton) (- (logand 1 31))) l_z)))))


(JR.classPackage "CenterStaticViewPositionFactory" "org.allbinary.view")

