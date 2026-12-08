;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.configuration

(defclass ApplicationConfiguration (JObject)
  ((f_logUtil :initform nil)
   (f_fullscreen :initform nil)
   (f_showTitleBar :initform nil)
   (f_progressBarView :initform nil)
   (f_FILE :initform nil)))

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
    (setf (slot-value this 'f_FILE) "ReloadConfiguration.dat")
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_isFile_1 (FileFactory.jm_getInstance_0) (JR.lexicalField this 'f_FILE))
                (progn
                (jm_read_0 this))
                (progn
                (jm_write_0 this)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_CONSTRUCTOR) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(unless (fboundp 'jm_read_0) (cl-defgeneric jm_read_0 (this)))
(cl-defmethod jm_read_0 ((this ApplicationConfiguration))
  (let (l_fileInputStreamFactory l_fileInputStream l_dataInputStream l_fullScreen l_progressBarView l_showTitleBar)
    (cl-block jreturn
        (setf l_fileInputStreamFactory (FileStreamFactory.jm_getInstance_0))
        (setf l_fileInputStream (jm_getFileInputStreamInstance_2 l_fileInputStreamFactory (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (JR.lexicalField this 'f_FILE)))
        (setf l_dataInputStream (AbDataInputStream.jnew_1 l_fileInputStream))
        (setf l_fullScreen (jm_readInt_0 l_dataInputStream))
        (if (= l_fullScreen 0)
            (progn
            (jm_setFullscreen_1 this nil))
            (if (= l_fullScreen 1)
            (progn
            (jm_setFullscreen_1 this t))
            (progn
            (JR.throw (JR.newException "Exception" "Invalid FullScreen ActivityConfiguration")))))
        (setf l_progressBarView (jm_readInt_0 l_dataInputStream))
        (if (= l_progressBarView 0)
            (progn
            (jm_setProgressBarView_1 this nil))
            (if (= l_progressBarView 1)
            (progn
            (jm_setProgressBarView_1 this t))
            (progn
            (JR.throw (JR.newException "Exception" "Invalid ProgressBarView ActivityConfiguration")))))
        (setf l_showTitleBar (jm_readInt_0 l_dataInputStream))
        (if (= l_showTitleBar 0)
            (progn
            (jm_setShowTitleBar_1 this nil))
            (if (= l_showTitleBar 1)
            (progn
            (jm_setShowTitleBar_1 this t))
            (progn
            (JR.throw (JR.newException "Exception" "Invalid ShowTitleBar ActivityConfiguration")))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Read Configuration: " (jm_toString_0 this)) this "read"))))

    
(unless (fboundp 'jm_write_0) (cl-defgeneric jm_write_0 (this)))
(cl-defmethod jm_write_0 ((this ApplicationConfiguration))
  (let (l_closeable l_fileInputStreamFactory l_fileOutputStream l_dataOutputStream)
    (cl-block jreturn
        (setf l_closeable (NullCloseable.jstatic_NULL_CLOSEABLE))
        (unwind-protect (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Write Configuration: " (jm_toString_0 this)) this "write")
            (setf l_fileInputStreamFactory (FileStreamFactory.jm_getInstance_0))
            (setf l_fileOutputStream (jm_getFileOutputStreamInstance_2 l_fileInputStreamFactory (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (JR.lexicalField this 'f_FILE)))
            (setf l_dataOutputStream (AbDataOutputStream.jnew_1 l_fileOutputStream))
            (setf l_closeable l_dataOutputStream)
            (if (jm_isFullscreen_0 this)
                (progn
                (jm_writeInt_1 l_dataOutputStream 1))
                (progn
                (jm_writeInt_1 l_dataOutputStream 0)))
            (if (jm_isProgressBarView_0 this)
                (progn
                (jm_writeInt_1 l_dataOutputStream 1))
                (progn
                (jm_writeInt_1 l_dataOutputStream 0)))
            (if (jm_isShowTitleBar_0 this)
                (progn
                (jm_writeInt_1 l_dataOutputStream 1))
                (progn
                (jm_writeInt_1 l_dataOutputStream 0)))
            (jm_flush_0 l_dataOutputStream)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (jm_close_1 (StreamUtil.jm_getInstance_0) l_closeable))))))

    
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

