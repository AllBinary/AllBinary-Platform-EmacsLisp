;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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

(defclass MidletActivityBase (Activity)
  ())

(JR.registerInterfaces (quote MidletActivityBase) (quote (GameFeatureListenerInterface GameInitializedListenerInterface SimpleProgressActivityInterface KeyInputViewCompositeInterface GenericMotionEventVerifyInterface )))

(defun MidletActivityBase.jnew_0 ()
  (let ((this (make-instance 'MidletActivityBase)))
    (MidletActivityBase.jinit_0 this)
    this))

(defun MidletActivityBase.jinit_0 (this)
  (JR.superInit "Activity" 0 this)
  this)

    
(unless (fboundp 'jm_onGameFeatureChange_1) (cl-defgeneric jm_onGameFeatureChange_1 (this p1)))
(cl-defmethod jm_onGameFeatureChange_1 ((this MidletActivityBase) l_gameFeatureEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this MidletActivityBase) l_eventObject)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onGameInitialized_1) (cl-defgeneric jm_onGameInitialized_1 (this p1)))
(cl-defmethod jm_onGameInitialized_1 ((this MidletActivityBase) l_gameInitializedEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onSetProgress_2) (cl-defgeneric jm_onSetProgress_2 (this p1 p2)))
(cl-defmethod jm_onSetProgress_2 ((this MidletActivityBase) l_value l_text)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onDismissProgress_1) (cl-defgeneric jm_onDismissProgress_1 (this p1)))
(cl-defmethod jm_onDismissProgress_1 ((this MidletActivityBase) l_animationSequence)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onShowProgress_2) (cl-defgeneric jm_onShowProgress_2 (this p1 p2)))
(cl-defmethod jm_onShowProgress_2 ((this MidletActivityBase) l_indeterminate l_animationSequence)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getRootView_0) (cl-defgeneric jm_getRootView_0 (this)))
(cl-defmethod jm_getRootView_0 ((this MidletActivityBase))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getView_0) (cl-defgeneric jm_getView_0 (this)))
(cl-defmethod jm_getView_0 ((this MidletActivityBase))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setKeyInputView_1) (cl-defgeneric jm_setKeyInputView_1 (this p1)))
(cl-defmethod jm_setKeyInputView_1 ((this MidletActivityBase) l_keyInputView)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onGenericMotionEvent_1) (cl-defgeneric jm_onGenericMotionEvent_1 (this p1)))
(cl-defmethod jm_onGenericMotionEvent_1 ((this MidletActivityBase) l_event)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "MidletActivityBase" "Activity")
(JR.inheritStatics "MidletActivityBase" "GameFeatureListenerInterface")
(JR.inheritStatics "MidletActivityBase" "GameInitializedListenerInterface")
(JR.inheritStatics "MidletActivityBase" "SimpleProgressActivityInterface")
(JR.inheritStatics "MidletActivityBase" "KeyInputViewCompositeInterface")
(JR.inheritStatics "MidletActivityBase" "GenericMotionEventVerifyInterface")


(JR.classPackage "MidletActivityBase" "org.allbinary.android.activity")

