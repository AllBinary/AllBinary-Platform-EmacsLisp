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
;;;; package org.allbinary.android.activity

(defclass SimpleProgressActivityInterface (JObject)
  ())

(defun SimpleProgressActivityInterface.jnew_0 ()
  (let ((this (make-instance 'SimpleProgressActivityInterface)))
    (SimpleProgressActivityInterface.jinit_0 this)
    this))

(defun SimpleProgressActivityInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_runOnUiThread_1) (cl-defgeneric jm_runOnUiThread_1 (this p1)))
(cl-defmethod jm_runOnUiThread_1 ((this SimpleProgressActivityInterface) l_action)
  (JR.throw (JR.newException "AbstractMethodError" "runOnUiThread")))

    
(unless (fboundp 'jm_onSetProgress_2) (cl-defgeneric jm_onSetProgress_2 (this p1 p2)))
(cl-defmethod jm_onSetProgress_2 ((this SimpleProgressActivityInterface) l_value l_text)
  (JR.throw (JR.newException "AbstractMethodError" "onSetProgress")))

    
(unless (fboundp 'jm_onDismissProgress_1) (cl-defgeneric jm_onDismissProgress_1 (this p1)))
(cl-defmethod jm_onDismissProgress_1 ((this SimpleProgressActivityInterface) l_animationSequence)
  (JR.throw (JR.newException "AbstractMethodError" "onDismissProgress")))

    
(unless (fboundp 'jm_onShowProgress_2) (cl-defgeneric jm_onShowProgress_2 (this p1 p2)))
(cl-defmethod jm_onShowProgress_2 ((this SimpleProgressActivityInterface) l_indeterminate l_animationSequence)
  (JR.throw (JR.newException "AbstractMethodError" "onShowProgress")))


(JR.classPackage "SimpleProgressActivityInterface" "org.allbinary.android.activity")

