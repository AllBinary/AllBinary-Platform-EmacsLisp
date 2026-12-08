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
;;;; package org.allbinary.graphics.canvas.transition.progress

(defclass AndroidTitleProgressBar (ProgressCanvas)
  ((f_showTitleProgressBarRunnable :initform nil)
   (f_dismissTitleProgressBarRunnable :initform nil)
   (f_progressDialogPortionSetProgressRunnable :initform nil)
   (f_progressDialogSetProgressRunnable :initform nil)
   (f_progressActivity :initform nil)
   (f_portion :initform 0)))

(defclass AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable (JObject)
  ((f_androidTitleProgressBar :initform nil)))

(JR.registerInterfaces (quote AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable) (quote (Runnable )))

        
(defun AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jnew_1 (l_androidTitleProgressBar)
  (let ((this (make-instance 'AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable)))
    (JR.rememberOuter this)
    (AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jinit_1 this l_androidTitleProgressBar)
    this))

(defun AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jinit_1 (this l_androidTitleProgressBar)
        
  (let ()
    (cl-block jreturn
            (setf (JR.lexicalField this 'f_androidTitleProgressBar) l_androidTitleProgressBar)))
  this)

        
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable))
  (let (l_logUtil l_commonStrings l_value)
    (cl-block jreturn
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (condition-case jcaught (progn
                (setf l_value (JR.i32 (jm_getValue_0 (JR.lexicalField this 'f_androidTitleProgressBar))))
                (jm_onTitleProgressBarSetProgress_1 (slot-value (JR.lexicalField this 'f_androidTitleProgressBar) 'f_progressActivity) l_value)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable" "Runnable")


(defclass AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable (JObject)
  ((f_androidTitleProgressBar :initform nil)))

(JR.registerInterfaces (quote AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable) (quote (Runnable )))

        
(defun AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jnew_1 (l_androidTitleProgressBar)
  (let ((this (make-instance 'AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable)))
    (JR.rememberOuter this)
    (AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jinit_1 this l_androidTitleProgressBar)
    this))

(defun AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jinit_1 (this l_androidTitleProgressBar)
        
  (let ()
    (cl-block jreturn
            (setf (JR.lexicalField this 'f_androidTitleProgressBar) l_androidTitleProgressBar)))
  this)

        
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable))
  (let (l_logUtil l_commonStrings l_value)
    (cl-block jreturn
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (condition-case jcaught (progn
                (setf l_value (JR.i32 (+ (jm_getValue_0 (JR.lexicalField this 'f_androidTitleProgressBar)) (/ (jm_getMaxValue_0 (JR.lexicalField this 'f_androidTitleProgressBar)) (slot-value (JR.lexicalField this 'f_androidTitleProgressBar) 'f_portion)))))
                (jm_onTitleProgressBarSetProgress_1 (slot-value (JR.lexicalField this 'f_androidTitleProgressBar) 'f_progressActivity) l_value)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable" "Runnable")


(defclass AndroidTitleProgressBar_ShowTitleProgressBarRunnable (JObject)
  ((f_androidTitleProgressBar :initform nil)))

(JR.registerInterfaces (quote AndroidTitleProgressBar_ShowTitleProgressBarRunnable) (quote (Runnable )))

        
(defun AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jnew_1 (l_androidTitleProgressBar)
  (let ((this (make-instance 'AndroidTitleProgressBar_ShowTitleProgressBarRunnable)))
    (JR.rememberOuter this)
    (AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jinit_1 this l_androidTitleProgressBar)
    this))

(defun AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jinit_1 (this l_androidTitleProgressBar)
        
  (let ()
    (cl-block jreturn
            (setf (JR.lexicalField this 'f_androidTitleProgressBar) l_androidTitleProgressBar)))
  this)

        
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this AndroidTitleProgressBar_ShowTitleProgressBarRunnable))
  (let (l_logUtil l_commonStrings l_maxValue)
    (cl-block jreturn
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (condition-case jcaught (progn
                (setf l_maxValue (JR.i32 (jm_getMaxValue_0 (JR.lexicalField this 'f_androidTitleProgressBar))))
                (jm_onShowTitleProgressBar_2 (slot-value (JR.lexicalField this 'f_androidTitleProgressBar) 'f_progressActivity) l_maxValue nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "AndroidTitleProgressBar_ShowTitleProgressBarRunnable" "Runnable")


(defclass AndroidTitleProgressBar_DismissTitleProgressBarRunnable (JObject)
  ((f_androidTitleProgressBar :initform nil)))

(JR.registerInterfaces (quote AndroidTitleProgressBar_DismissTitleProgressBarRunnable) (quote (Runnable )))

        
(defun AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jnew_1 (l_androidTitleProgressBar)
  (let ((this (make-instance 'AndroidTitleProgressBar_DismissTitleProgressBarRunnable)))
    (JR.rememberOuter this)
    (AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jinit_1 this l_androidTitleProgressBar)
    this))

(defun AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jinit_1 (this l_androidTitleProgressBar)
        
  (let ()
    (cl-block jreturn
            (setf (JR.lexicalField this 'f_androidTitleProgressBar) l_androidTitleProgressBar)))
  this)

        
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this AndroidTitleProgressBar_DismissTitleProgressBarRunnable))
  (let (l_logUtil l_commonStrings)
    (cl-block jreturn
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (condition-case jcaught (progn
                (jm_onDismissTitleProgressBar_0 (slot-value (JR.lexicalField this 'f_androidTitleProgressBar) 'f_progressActivity))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "AndroidTitleProgressBar_DismissTitleProgressBarRunnable" "Runnable")


    
(defun AndroidTitleProgressBar.jnew_3 (l_title l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'AndroidTitleProgressBar)))
    (AndroidTitleProgressBar.jinit_3 this l_title l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun AndroidTitleProgressBar.jinit_3 (this l_title l_backgroundBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ProgressCanvas" 3 this l_title l_backgroundBasicColor l_foregroundBasicColor)
    (setf (slot-value this 'f_showTitleProgressBarRunnable) (let ((*JR.enclosingInstance* this)) (AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jnew_1 this)))
    (setf (slot-value this 'f_dismissTitleProgressBarRunnable) (let ((*JR.enclosingInstance* this)) (AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jnew_1 this)))
    (setf (slot-value this 'f_progressDialogPortionSetProgressRunnable) (let ((*JR.enclosingInstance* this)) (AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jnew_1 this)))
    (setf (slot-value this 'f_progressDialogSetProgressRunnable) (let ((*JR.enclosingInstance* this)) (AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jnew_1 this)))
    (setf (slot-value this 'f_progressActivity) (NullProgressActivity.jstatic_NULL_PROGRESS_ACTIVITY))
    (setf (slot-value this 'f_portion) 0) nil)))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this AndroidTitleProgressBar) l_activity)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_progressActivity) l_activity))))

    
(unless (fboundp 'jm_isInitialized_0) (cl-defgeneric jm_isInitialized_0 (this)))
(cl-defmethod jm_isInitialized_0 ((this AndroidTitleProgressBar))
  (let ()
    (cl-block jreturn
        (if (not (eq (JR.lexicalField this 'f_progressActivity) (NullProgressActivity.jstatic_NULL_PROGRESS_ACTIVITY)))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_start_0) (cl-defgeneric jm_start_0 (this)))
(cl-defmethod jm_start_0 ((this AndroidTitleProgressBar))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START_METHOD_NAME))
            (JR.superCall (quote ProgressCanvas) (function jm_start_0) this)
            (jm_runOnUiThread_1 (JR.lexicalField this 'f_progressActivity) (JR.lexicalField this 'f_showTitleProgressBarRunnable))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START_METHOD_NAME) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_end_0) (cl-defgeneric jm_end_0 (this)))
(cl-defmethod jm_end_0 ((this AndroidTitleProgressBar))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END_METHOD_NAME))
            (jm_runOnUiThread_1 (JR.lexicalField this 'f_progressActivity) (JR.lexicalField this 'f_dismissTitleProgressBarRunnable))
            (JR.superCall (quote ProgressCanvas) (function jm_end_0) this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END_METHOD_NAME) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addPortion_3) (cl-defgeneric jm_addPortion_3 (this p1 p2 p3)))
(cl-defmethod jm_addPortion_3 ((this AndroidTitleProgressBar) l_value l_text l_index)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (JR.superCall (quote ProgressCanvas) (function jm_addPortion_3) this l_value l_text l_index)
            (setf (JR.lexicalField this 'f_portion) l_value)
            (jm_runOnUiThread_1 (JR.lexicalField this 'f_progressActivity) (JR.lexicalField this 'f_progressDialogPortionSetProgressRunnable))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (JR.lexicalField this 'f_ADD_PORTION) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addNormalPortion_2) (cl-defgeneric jm_addNormalPortion_2 (this p1 p2)))
(cl-defmethod jm_addNormalPortion_2 ((this AndroidTitleProgressBar) l_value l_text)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (JR.superCall (quote ProgressCanvas) (function jm_addNormalPortion_2) this l_value l_text)
            (setf (JR.lexicalField this 'f_portion) l_value)
            (jm_runOnUiThread_1 (JR.lexicalField this 'f_progressActivity) (JR.lexicalField this 'f_progressDialogPortionSetProgressRunnable))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (JR.lexicalField this 'f_ADD_PORTION) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setValue_1) (cl-defgeneric jm_setValue_1 (this p1)))
(cl-defmethod jm_setValue_1 ((this AndroidTitleProgressBar) l_value)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (JR.superCall (quote ProgressCanvas) (function jm_setValue_1) this l_value)
            (jm_runOnUiThread_1 (JR.lexicalField this 'f_progressActivity) (JR.lexicalField this 'f_progressDialogSetProgressRunnable))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "setValue" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_waitUntilDisplayed_0) (cl-defgeneric jm_waitUntilDisplayed_0 (this)))
(cl-defmethod jm_waitUntilDisplayed_0 ((this AndroidTitleProgressBar))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this AndroidTitleProgressBar) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))
(JR.inheritStatics "AndroidTitleProgressBar" "ProgressCanvas")


(JR.classPackage "AndroidTitleProgressBar" "org.allbinary.graphics.canvas.transition.progress")

