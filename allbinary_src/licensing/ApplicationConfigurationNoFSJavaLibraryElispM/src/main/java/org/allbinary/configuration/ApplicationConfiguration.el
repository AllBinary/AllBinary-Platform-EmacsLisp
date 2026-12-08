;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.configuration

(defclass ApplicationConfiguration (JObject)
  ((f_logUtil :initform nil)
   (f_fullscreen :initform nil)
   (f_showTitleBar :initform nil)
   (f_progressBarView :initform nil)))

(defvar ApplicationConfiguration.jcell_instance :jnone)
(defun ApplicationConfiguration.jstatic_instance ()
  (when (eq ApplicationConfiguration.jcell_instance :jnone) (setq ApplicationConfiguration.jcell_instance nil) (setq ApplicationConfiguration.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  ApplicationConfiguration.jcell_instance)
(defun ApplicationConfiguration.jset_instance (value) (setq ApplicationConfiguration.jcell_instance value))
(gv-define-simple-setter ApplicationConfiguration.jstatic_instance ApplicationConfiguration.jset_instance)

    
(defun ApplicationConfiguration.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (ApplicationConfiguration.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (ApplicationConfiguration.jstatic_instance) (ApplicationConfiguration.jnew_0))))
        (cl-return-from jreturn (ApplicationConfiguration.jstatic_instance)))))

    
(defun ApplicationConfiguration.jnew_0 ()
  (let ((this (make-instance 'ApplicationConfiguration)))
    (ApplicationConfiguration.jinit_0 this)
    this))

(defun ApplicationConfiguration.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_fullscreen) t)
    (setf (slot-value this 'f_showTitleBar) nil)
    (setf (slot-value this 'f_progressBarView) nil)
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_read_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_CONSTRUCTOR) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(unless (fboundp 'jm_read_0) (cl-defgeneric jm_read_0 (this)))
(cl-defmethod jm_read_0 ((this ApplicationConfiguration))
  (let ()
    (cl-block jreturn
        (jm_setFullscreen_1 this t)
        (jm_setProgressBarView_1 this nil)
        (jm_setShowTitleBar_1 this nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Read Configuration: " (jm_toString_0 this)) this "read"))))

    
(unless (fboundp 'jm_write_0) (cl-defgeneric jm_write_0 (this)))
(cl-defmethod jm_write_0 ((this ApplicationConfiguration))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this ApplicationConfiguration) l_gameFeature)
  (let (l_features)
    (cl-block jreturn
        (if (eq l_gameFeature (slot-value (MainFeatureFactory.jm_getInstance_0) 'f_FULL_SCREEN))
            (progn
            (setf l_features (Features.jm_getInstance_0))
            (if (jm_isFeature_1 l_features l_gameFeature)
                (progn
                (if (not (jm_isFullscreen_0 this))
                    (progn
                    (jm_setFullscreen_1 this t)
                    (jm_write_0 this))))
                (progn
                (if (jm_isFullscreen_0 this)
                    (progn
                    (jm_setFullscreen_1 this nil)
                    (jm_write_0 this))))))))))

    
(unless (fboundp 'jm_setFullscreen_1) (cl-defgeneric jm_setFullscreen_1 (this p1)))
(cl-defmethod jm_setFullscreen_1 ((this ApplicationConfiguration) l_fullscreen)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_fullscreen) l_fullscreen))))

    
(unless (fboundp 'jm_isFullscreen_0) (cl-defgeneric jm_isFullscreen_0 (this)))
(cl-defmethod jm_isFullscreen_0 ((this ApplicationConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_fullscreen)))))

    
(unless (fboundp 'jm_setShowTitleBar_1) (cl-defgeneric jm_setShowTitleBar_1 (this p1)))
(cl-defmethod jm_setShowTitleBar_1 ((this ApplicationConfiguration) l_showTitleBar)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_showTitleBar) l_showTitleBar))))

    
(unless (fboundp 'jm_isShowTitleBar_0) (cl-defgeneric jm_isShowTitleBar_0 (this)))
(cl-defmethod jm_isShowTitleBar_0 ((this ApplicationConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_showTitleBar)))))

    
(unless (fboundp 'jm_setProgressBarView_1) (cl-defgeneric jm_setProgressBarView_1 (this p1)))
(cl-defmethod jm_setProgressBarView_1 ((this ApplicationConfiguration) l_progressBarView)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_progressBarView) l_progressBarView))))

    
(unless (fboundp 'jm_isProgressBarView_0) (cl-defgeneric jm_isProgressBarView_0 (this)))
(cl-defmethod jm_isProgressBarView_0 ((this ApplicationConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_progressBarView)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this ApplicationConfiguration))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "isFullscreen: ")
        (jm_appendboolean_1 l_stringBuffer (jm_isFullscreen_0 this))
        (jm_append_1 l_stringBuffer " isProgressBarView: ")
        (jm_appendboolean_1 l_stringBuffer (jm_isProgressBarView_0 this))
        (jm_append_1 l_stringBuffer " isShowTitleBar: ")
        (jm_appendboolean_1 l_stringBuffer (jm_isShowTitleBar_0 this))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "ApplicationConfiguration" "org.allbinary.configuration")

