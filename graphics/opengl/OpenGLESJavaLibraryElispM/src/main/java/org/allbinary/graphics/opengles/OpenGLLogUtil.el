;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.opengles

(defclass OpenGLLogUtil (JObject)
  ((f_MAX_TEXTURE :initform nil)
   (f_LOG_ERROR :initform nil)
   (f_IMAGE :initform nil)))

(defvar OpenGLLogUtil.jcell_instance :jnone)
(defun OpenGLLogUtil.jstatic_instance ()
  (when (eq OpenGLLogUtil.jcell_instance :jnone) (setq OpenGLLogUtil.jcell_instance nil) (setq OpenGLLogUtil.jcell_instance (OpenGLLogUtil.jnew_0)))
  OpenGLLogUtil.jcell_instance)
(defun OpenGLLogUtil.jset_instance (value) (setq OpenGLLogUtil.jcell_instance value))
(gv-define-simple-setter OpenGLLogUtil.jstatic_instance OpenGLLogUtil.jset_instance)

(defun OpenGLLogUtil.jnew_0 ()
  (let ((this (make-instance 'OpenGLLogUtil)))
    (OpenGLLogUtil.jinit_0 this)
    this))

(defun OpenGLLogUtil.jinit_0 (this)
    (setf (slot-value this 'f_MAX_TEXTURE) " Max Texture Size: ")
    (setf (slot-value this 'f_LOG_ERROR) "logError")
    (setf (slot-value this 'f_IMAGE) " Image: ")
  this)

    
(defun OpenGLLogUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLLogUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_logError_1) (cl-defgeneric jm_logError_1 (this p1)))
(cl-defmethod jm_logError_1 ((this OpenGLLogUtil) l_gl)
  (let (l_error l_stringBuffer l_maxTextureSize)
    (cl-block jreturn
        (setf l_error (jm_glGetError_0 l_gl))
        (if (/= l_error (GL10.jstatic_GL_NO_ERROR))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (slot-value (OpenGLStrings.jm_getInstance_0) 'f_GL_ERROR_LABEL))
            (jm_appendint_1 l_stringBuffer l_error)
            (if (= l_error 1281)
                (progn
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_MAX_TEXTURE))
                (setf l_maxTextureSize (JR.tagArray "I" (JR.newArray 0 1)))
                (jm_glGetIntegerv_3 l_gl (GL10.jstatic_GL_MAX_TEXTURE_SIZE) l_maxTextureSize 0)
                (jm_appendint_1 l_stringBuffer (aref l_maxTextureSize 0))))
            (if (= l_error 1280)
                (progn
                (PreLogUtil.jm_put_3 (jm_toString_0 l_stringBuffer) this (slot-value (OpenGLStrings.jm_getInstance_0) 'f_SET)))
                (progn
                (ForcedLogUtil.jm_log_2 (jm_toString_0 l_stringBuffer) this))))))))

    
(unless (fboundp 'jm_logError_2) (cl-defgeneric jm_logError_2 (this p1 p2)))
(cl-defmethod jm_logError_2 ((this OpenGLLogUtil) l_gl l_image)
  (let (l_error l_stringBuffer l_maxTextureSize)
    (cl-block jreturn
        (setf l_error (jm_glGetError_0 l_gl))
        (if (/= l_error (GL10.jstatic_GL_NO_ERROR))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (slot-value (OpenGLStrings.jm_getInstance_0) 'f_GL_ERROR_LABEL))
            (jm_appendint_1 l_stringBuffer l_error)
            (if (= l_error 1281)
                (progn
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_MAX_TEXTURE))
                (setf l_maxTextureSize (JR.tagArray "I" (JR.newArray 0 1)))
                (jm_glGetIntegerv_3 l_gl (GL10.jstatic_GL_MAX_TEXTURE_SIZE) l_maxTextureSize 0)
                (jm_appendint_1 l_stringBuffer (aref l_maxTextureSize 0))))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_IMAGE))
            (jm_append_1 l_stringBuffer (jm_toString_0 l_image))
            (PreLogUtil.jm_put_3 (jm_toString_0 l_stringBuffer) this (JR.lexicalField this 'f_LOG_ERROR)))))))


(JR.classPackage "OpenGLLogUtil" "org.allbinary.graphics.opengles")

