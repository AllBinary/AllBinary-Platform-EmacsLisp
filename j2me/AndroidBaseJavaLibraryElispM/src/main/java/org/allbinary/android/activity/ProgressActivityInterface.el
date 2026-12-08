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

(defclass ProgressActivityInterface (JObject)
  ())

(defun ProgressActivityInterface.jnew_0 ()
  (let ((this (make-instance 'ProgressActivityInterface)))
    (ProgressActivityInterface.jinit_0 this)
    this))

(defun ProgressActivityInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_runOnUiThread_1) (cl-defgeneric jm_runOnUiThread_1 (this p1)))
(cl-defmethod jm_runOnUiThread_1 ((this ProgressActivityInterface) l_action)
  (JR.throw (JR.newException "AbstractMethodError" "runOnUiThread")))

    
(unless (fboundp 'jm_onDismissTitleProgressBar_0) (cl-defgeneric jm_onDismissTitleProgressBar_0 (this)))
(cl-defmethod jm_onDismissTitleProgressBar_0 ((this ProgressActivityInterface))
  (JR.throw (JR.newException "AbstractMethodError" "onDismissTitleProgressBar")))

    
(unless (fboundp 'jm_onShowTitleProgressBar_2) (cl-defgeneric jm_onShowTitleProgressBar_2 (this p1 p2)))
(cl-defmethod jm_onShowTitleProgressBar_2 ((this ProgressActivityInterface) l_value l_indeterminate)
  (JR.throw (JR.newException "AbstractMethodError" "onShowTitleProgressBar")))

    
(unless (fboundp 'jm_onTitleProgressBarSetProgress_1) (cl-defgeneric jm_onTitleProgressBarSetProgress_1 (this p1)))
(cl-defmethod jm_onTitleProgressBarSetProgress_1 ((this ProgressActivityInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "onTitleProgressBarSetProgress")))


(JR.classPackage "ProgressActivityInterface" "org.allbinary.android.activity")

