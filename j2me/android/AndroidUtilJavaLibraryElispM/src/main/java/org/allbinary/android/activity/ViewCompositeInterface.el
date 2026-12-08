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

(defclass ViewCompositeInterface (JObject)
  ())

(defun ViewCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'ViewCompositeInterface)))
    (ViewCompositeInterface.jinit_0 this)
    this))

(defun ViewCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getRootView_0) (cl-defgeneric jm_getRootView_0 (this)))
(cl-defmethod jm_getRootView_0 ((this ViewCompositeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getRootView")))

    
(unless (fboundp 'jm_getView_0) (cl-defgeneric jm_getView_0 (this)))
(cl-defmethod jm_getView_0 ((this ViewCompositeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getView")))

    
(unless (fboundp 'jm_runOnUiThread_1) (cl-defgeneric jm_runOnUiThread_1 (this p1)))
(cl-defmethod jm_runOnUiThread_1 ((this ViewCompositeInterface) l_action)
  (JR.throw (JR.newException "AbstractMethodError" "runOnUiThread")))


(JR.classPackage "ViewCompositeInterface" "org.allbinary.android.activity")

