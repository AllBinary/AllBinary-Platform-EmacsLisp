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
;;;; package org.allbinary.android.input.api3

(defclass ShowVirtualKeyboardRunnable (JObject)
  ((f_logUtil :initform nil)
   (f_activity :initform nil)))

(JR.registerInterfaces (quote ShowVirtualKeyboardRunnable) (quote (Runnable )))

    
(defun ShowVirtualKeyboardRunnable.jnew_1 (l_activity)
  (let ((this (make-instance 'ShowVirtualKeyboardRunnable)))
    (ShowVirtualKeyboardRunnable.jinit_1 this l_activity)
    this))

(defun ShowVirtualKeyboardRunnable.jinit_1 (this l_activity)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_activity) l_activity)))
  this)

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this ShowVirtualKeyboardRunnable))
  (let (l_inputMethodManager l_viewCompositeInterface l_view l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_inputMethodManager (jm_getSystemService_1 (JR.lexicalField this 'f_activity) (Context.jstatic_INPUT_METHOD_SERVICE)))
            (setf l_viewCompositeInterface (JR.lexicalField this 'f_activity))
            (if (null l_viewCompositeInterface)
                (progn
                (ForcedLogUtil.jm_log_2 "Activity Null" this)))
            (setf l_view (jm_getView_0 l_viewCompositeInterface))
            (jm_toggleSoftInputFromWindow_3 l_inputMethodManager (jm_getWindowToken_0 l_view) (InputMethodManager.jstatic_SHOW_FORCED) 0)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "ShowVirtualKeyboardRunnable" "Runnable")


(JR.classPackage "ShowVirtualKeyboardRunnable" "org.allbinary.android.input.api3")

