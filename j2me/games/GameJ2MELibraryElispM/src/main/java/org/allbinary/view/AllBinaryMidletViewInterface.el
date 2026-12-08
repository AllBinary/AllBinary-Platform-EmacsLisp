;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.view

(defclass AllBinaryMidletViewInterface (JObject)
  ())

(JR.registerInterfaces (quote AllBinaryMidletViewInterface) (quote (MidletCompositeInterface EmulatorViewInterface DemoGameMidletEventListener GameInitializedListenerInterface )))

(defun AllBinaryMidletViewInterface.jnew_0 ()
  (let ((this (make-instance 'AllBinaryMidletViewInterface)))
    (AllBinaryMidletViewInterface.jinit_0 this)
    this))

(defun AllBinaryMidletViewInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onResume_0) (cl-defgeneric jm_onResume_0 (this)))
(cl-defmethod jm_onResume_0 ((this AllBinaryMidletViewInterface))
  (JR.throw (JR.newException "AbstractMethodError" "onResume")))

    
(unless (fboundp 'jm_onPause_0) (cl-defgeneric jm_onPause_0 (this)))
(cl-defmethod jm_onPause_0 ((this AllBinaryMidletViewInterface))
  (JR.throw (JR.newException "AbstractMethodError" "onPause")))

    
(unless (fboundp 'jm_onDestroy_0) (cl-defgeneric jm_onDestroy_0 (this)))
(cl-defmethod jm_onDestroy_0 ((this AllBinaryMidletViewInterface))
  (JR.throw (JR.newException "AbstractMethodError" "onDestroy")))
(JR.inheritStatics "AllBinaryMidletViewInterface" "MidletCompositeInterface")
(JR.inheritStatics "AllBinaryMidletViewInterface" "EmulatorViewInterface")
(JR.inheritStatics "AllBinaryMidletViewInterface" "DemoGameMidletEventListener")
(JR.inheritStatics "AllBinaryMidletViewInterface" "GameInitializedListenerInterface")


(JR.classPackage "AllBinaryMidletViewInterface" "org.allbinary.view")

