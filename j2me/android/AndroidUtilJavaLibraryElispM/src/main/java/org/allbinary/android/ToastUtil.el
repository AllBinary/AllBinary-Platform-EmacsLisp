;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.android

(defclass ToastUtil (JObject)
  ((f_logUtil :initform nil)))

;A member class instead of a local class using the method parameters since most of the converted languages do not have local classes.
(defclass ToastUtil_MakeToast (JObject)
  ((f_context :initform nil)
   (f_string :initform nil)
   (f_time :initform 0)))

(JR.registerInterfaces (quote ToastUtil_MakeToast) (quote (Runnable )))

        
(defun ToastUtil_MakeToast.jnew_3 (l_context l_string l_time)
  (let ((this (make-instance 'ToastUtil_MakeToast)))
    (JR.rememberOuter this)
    (ToastUtil_MakeToast.jinit_3 this l_context l_string l_time)
    this))

(defun ToastUtil_MakeToast.jinit_3 (this l_context l_string l_time)
        
        
        
  (let ()
    (cl-block jreturn
            (setf (JR.lexicalField this 'f_context) l_context)
            (setf (JR.lexicalField this 'f_string) l_string)
            (setf (JR.lexicalField this 'f_time) l_time)))
  this)

        
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this ToastUtil_MakeToast))
  (let (l_logUtil l_commonStrings)
    (cl-block jreturn
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (condition-case jcaught (progn
                (jm_show_0 (Toast.jm_makeText_3 (JR.lexicalField this 'f_context) (JR.lexicalField this 'f_string) (JR.lexicalField this 'f_time)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "ToastUtil_MakeToast" "Runnable")


(defvar ToastUtil.jcell_instance :jnone)
(defun ToastUtil.jstatic_instance ()
  (when (eq ToastUtil.jcell_instance :jnone) (setq ToastUtil.jcell_instance nil) (setq ToastUtil.jcell_instance (ToastUtil.jnew_0)))
  ToastUtil.jcell_instance)
(defun ToastUtil.jset_instance (value) (setq ToastUtil.jcell_instance value))
(gv-define-simple-setter ToastUtil.jstatic_instance ToastUtil.jset_instance)

(defun ToastUtil.jnew_0 ()
  (let ((this (make-instance 'ToastUtil)))
    (ToastUtil.jinit_0 this)
    this))

(defun ToastUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(defun ToastUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ToastUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_makeToast_4) (cl-defgeneric jm_makeToast_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_makeToast_4 ((this ToastUtil) l_view l_context l_message l_time)
  (let ()
    (cl-block jreturn
        (jm_post_1 l_view (let ((*JR.enclosingInstance* this)) (ToastUtil_MakeToast.jnew_3 l_context l_message l_time))))))


(JR.classPackage "ToastUtil" "org.allbinary.android")

