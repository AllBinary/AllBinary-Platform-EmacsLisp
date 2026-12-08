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
;;;; package org.allbinary.graphics.opengles

(defclass OpenGLConfiguration (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_opengl :initform nil)
   (f_type :initform nil)
   (f_imageColor :initform nil)
   (f_color :initform nil)
   (f_versionSelector :initform nil)))

(defvar OpenGLConfiguration.jcell_instance :jnone)
(defun OpenGLConfiguration.jstatic_instance ()
  (when (eq OpenGLConfiguration.jcell_instance :jnone) (setq OpenGLConfiguration.jcell_instance nil) (setq OpenGLConfiguration.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  OpenGLConfiguration.jcell_instance)
(defun OpenGLConfiguration.jset_instance (value) (setq OpenGLConfiguration.jcell_instance value))
(gv-define-simple-setter OpenGLConfiguration.jstatic_instance OpenGLConfiguration.jset_instance)

    
(defun OpenGLConfiguration.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (OpenGLConfiguration.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (OpenGLConfiguration.jstatic_instance) (OpenGLConfiguration.jnew_0))))
        (cl-return-from jreturn (OpenGLConfiguration.jstatic_instance)))))

    
(defun OpenGLConfiguration.jnew_0 ()
  (let ((this (make-instance 'OpenGLConfiguration)))
    (OpenGLConfiguration.jinit_0 this)
    this))

(defun OpenGLConfiguration.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_opengl) nil)
    (setf (slot-value this 'f_type) (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL_AS_GAME_THREAD))
    (setf (slot-value this 'f_imageColor) (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_IMAGE_COLOR_DEPTH_4444))
    (setf (slot-value this 'f_color) (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_IMAGE_COLOR_DEPTH_4444))
    (setf (slot-value this 'f_versionSelector) (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL_AUTO_SELECT))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_write_0) (cl-defgeneric jm_write_0 (this)))
(cl-defmethod jm_write_0 ((this OpenGLConfiguration))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this OpenGLConfiguration))
  (let (l_features)
    (cl-block jreturn
        (setf l_features (Features.jm_getInstance_0))
        (if (jm_isChangedFeature_1 (ChangedGameFeatureListener.jm_getInstance_0) (slot-value (MainFeatureFactory.jm_getInstance_0) 'f_STATIC))
            (progn
            (if (jm_isOpenGL_0 this)
                (progn
                (if (not (jm_isDefault_1 l_features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL)))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Turning on OpenGL" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))
                    (jm_addDefault_1 l_features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Using OpenGL Type Feature: " (JR.str (jm_getType_0 this))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))
                    (jm_addDefault_1 l_features (jm_getType_0 this))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Using OpenGL ImageColor Feature: " (JR.str (jm_getImageColor_0 this))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))
                    (jm_addDefault_1 l_features (jm_getImageColor_0 this))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Using OpenGL Color Feature: " (JR.str (jm_getColor_0 this))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))
                    (jm_addDefault_1 l_features (jm_getColor_0 this))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Using OpenGL Version Selector Feature: " (JR.str (jm_getVersionSelector_0 this))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))
                    (jm_addDefault_1 l_features (jm_getVersionSelector_0 this)))))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "OpenGL is Off" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT)))))
            (progn
            (if (and (jm_isOpenGL_0 this) (not (jm_isDefault_1 l_features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL))))
                (progn
                (PreLogUtil.jm_put_3 "OpenGL is set but not Enabled since Statics where not cleared (Reboot or Complete exit is Required)" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))))))
        (PreLogUtil.jm_put_3 (jm_toString_0 this) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT)))))

    
(unless (fboundp 'jm_update_2) (cl-defgeneric jm_update_2 (this p1 p2)))
(cl-defmethod jm_update_2 ((this OpenGLConfiguration) l_gameFeature l_colorLocked)
  (let (l_features l_openGLFeatureFactory l_modified)
    (cl-block jreturn
        (setf l_features (Features.jm_getInstance_0))
        (setf l_openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (setf l_modified nil)
        (if (eq l_gameFeature (slot-value l_openGLFeatureFactory 'f_OPENGL))
            (progn
            (if (jm_isFeature_1 l_features l_gameFeature)
                (progn
                (if (not (jm_isOpenGL_0 this))
                    (progn
                    (jm_setOpenGL_1 this t)
                    (setf l_modified t))))
                (progn
                (if (jm_isOpenGL_0 this)
                    (progn
                    (jm_setOpenGL_1 this nil)
                    (setf l_modified t)))))))
        (if (or (eq l_gameFeature (slot-value l_openGLFeatureFactory 'f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)) (eq l_gameFeature (slot-value l_openGLFeatureFactory 'f_OPENGL_AS_GAME_THREAD)))
            (progn
            (if (jm_isFeature_1 l_features l_gameFeature)
                (progn
                (if (not (eq l_gameFeature (jm_getType_0 this)))
                    (progn
                    (jm_setType_1 this l_gameFeature)
                    (setf l_modified t)))))))
        (if (or (or (eq l_gameFeature (slot-value l_openGLFeatureFactory 'f_IMAGE_COLOR_DEPTH_4444)) (eq l_gameFeature (slot-value l_openGLFeatureFactory 'f_IMAGE_COLOR_DEPTH_565))) (eq l_gameFeature (slot-value l_openGLFeatureFactory 'f_IMAGE_COLOR_DEPTH_8888)))
            (progn
            (if (jm_isFeature_1 l_features l_gameFeature)
                (progn
                (if (not (eq (jm_getImageColor_0 this) l_gameFeature))
                    (progn
                    (jm_setImageColor_1 this l_gameFeature)
                    (if l_colorLocked
                        (progn
                        (if (eq l_gameFeature (slot-value l_openGLFeatureFactory 'f_IMAGE_COLOR_DEPTH_4444))
                            (progn
                            (jm_setColor_1 this (slot-value l_openGLFeatureFactory 'f_OPENGL_COLOR_DEPTH_4444)))
                            (if (eq l_gameFeature (slot-value l_openGLFeatureFactory 'f_IMAGE_COLOR_DEPTH_565))
                            (progn
                            (jm_setColor_1 this (slot-value l_openGLFeatureFactory 'f_OPENGL_COLOR_DEPTH_565)))
                            (if (eq l_gameFeature (slot-value l_openGLFeatureFactory 'f_IMAGE_COLOR_DEPTH_8888))
                            (progn
                            (jm_setColor_1 this (slot-value l_openGLFeatureFactory 'f_OPENGL_COLOR_DEPTH_8888))))))))
                    (setf l_modified t)))))))
        (if (or (or (eq l_gameFeature (slot-value l_openGLFeatureFactory 'f_OPENGL_COLOR_DEPTH_4444)) (eq l_gameFeature (slot-value l_openGLFeatureFactory 'f_OPENGL_COLOR_DEPTH_565))) (eq l_gameFeature (slot-value l_openGLFeatureFactory 'f_OPENGL_COLOR_DEPTH_8888)))
            (progn
            (if (jm_isFeature_1 l_features l_gameFeature)
                (progn
                (if (not (eq (jm_getColor_0 this) l_gameFeature))
                    (progn
                    (jm_setColor_1 this l_gameFeature)
                    (setf l_modified t)))))))
        (if (or (eq l_gameFeature (slot-value l_openGLFeatureFactory 'f_OPENGL_AUTO_SELECT)) (eq l_gameFeature (slot-value l_openGLFeatureFactory 'f_OPENGL_MINIMUM)))
            (progn
            (if (jm_isFeature_1 l_features l_gameFeature)
                (progn
                (jm_setVersionSelector_1 this l_gameFeature)))
            (setf l_modified t))))))

    
(unless (fboundp 'jm_setOpenGL_1) (cl-defgeneric jm_setOpenGL_1 (this p1)))
(cl-defmethod jm_setOpenGL_1 ((this OpenGLConfiguration) l_opengl)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_opengl) l_opengl))))

    
(unless (fboundp 'jm_isOpenGL_0) (cl-defgeneric jm_isOpenGL_0 (this)))
(cl-defmethod jm_isOpenGL_0 ((this OpenGLConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_opengl)))))

    
(unless (fboundp 'jm_setImageColor_1) (cl-defgeneric jm_setImageColor_1 (this p1)))
(cl-defmethod jm_setImageColor_1 ((this OpenGLConfiguration) l_imageColor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageColor) l_imageColor))))

    
(unless (fboundp 'jm_getImageColor_0) (cl-defgeneric jm_getImageColor_0 (this)))
(cl-defmethod jm_getImageColor_0 ((this OpenGLConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_imageColor)))))

    
(unless (fboundp 'jm_setColor_1) (cl-defgeneric jm_setColor_1 (this p1)))
(cl-defmethod jm_setColor_1 ((this OpenGLConfiguration) l_color)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_color) l_color))))

    
(unless (fboundp 'jm_getColor_0) (cl-defgeneric jm_getColor_0 (this)))
(cl-defmethod jm_getColor_0 ((this OpenGLConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_color)))))

    
(unless (fboundp 'jm_setVersionSelector_1) (cl-defgeneric jm_setVersionSelector_1 (this p1)))
(cl-defmethod jm_setVersionSelector_1 ((this OpenGLConfiguration) l_versionSelector)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_versionSelector) l_versionSelector))))

    
(unless (fboundp 'jm_getVersionSelector_0) (cl-defgeneric jm_getVersionSelector_0 (this)))
(cl-defmethod jm_getVersionSelector_0 ((this OpenGLConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_versionSelector)))))

    
(unless (fboundp 'jm_setType_1) (cl-defgeneric jm_setType_1 (this p1)))
(cl-defmethod jm_setType_1 ((this OpenGLConfiguration) l_type)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_type) l_type))))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this OpenGLConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_type)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this OpenGLConfiguration))
  (let (l_stringBuffer l_stringUtil)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (jm_append_1 l_stringBuffer " isOpenGL: ")
        (jm_appendboolean_1 l_stringBuffer (jm_isOpenGL_0 this))
        (jm_append_1 l_stringBuffer " VersionSelector: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 l_stringUtil (jm_getVersionSelector_0 this)))
        (jm_append_1 l_stringBuffer " Type: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 l_stringUtil (jm_getType_0 this)))
        (jm_append_1 l_stringBuffer " Image Color: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 l_stringUtil (jm_getImageColor_0 this)))
        (jm_append_1 l_stringBuffer " Color: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 l_stringUtil (jm_getColor_0 this)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "OpenGLConfiguration" "org.allbinary.graphics.opengles")

