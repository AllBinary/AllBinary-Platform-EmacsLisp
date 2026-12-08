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
;;;; package org.allbinary.game.layer.resources

(defclass GameGraphicsResourceUtil (JObject)
  ((f_logUtil :initform nil)
   (f_SPRITE :initform nil)
   (f_QUARTER :initform nil)
   (f_name :initform nil)))

(defvar GameGraphicsResourceUtil.jcell_instance :jnone)
(defun GameGraphicsResourceUtil.jstatic_instance ()
  (when (eq GameGraphicsResourceUtil.jcell_instance :jnone) (setq GameGraphicsResourceUtil.jcell_instance nil) (setq GameGraphicsResourceUtil.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GameGraphicsResourceUtil.jcell_instance)
(defun GameGraphicsResourceUtil.jset_instance (value) (setq GameGraphicsResourceUtil.jcell_instance value))
(gv-define-simple-setter GameGraphicsResourceUtil.jstatic_instance GameGraphicsResourceUtil.jset_instance)

    
(defun GameGraphicsResourceUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (GameGraphicsResourceUtil.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GameGraphicsResourceUtil.jstatic_instance) (GameGraphicsResourceUtil.jnew_0))))
        (cl-return-from jreturn (GameGraphicsResourceUtil.jstatic_instance)))))

    
(defun GameGraphicsResourceUtil.jnew_0 ()
  (let ((this (make-instance 'GameGraphicsResourceUtil)))
    (GameGraphicsResourceUtil.jinit_0 this)
    this))

(defun GameGraphicsResourceUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_SPRITE) "_sprite")
    (setf (slot-value this 'f_QUARTER) "_quarter")
    (setf (slot-value this 'f_name) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf (JR.lexicalField this 'f_name) (jm_getString_0 this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_CONSTRUCTOR) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(unless (fboundp 'jm_getString_0) (cl-defgeneric jm_getString_0 (this)))
(cl-defmethod jm_getString_0 ((this GameGraphicsResourceUtil))
  (let (l_graphicsFeatureFactory l_graphicsFeature l_features)
    (cl-block jreturn
        (setf l_graphicsFeatureFactory (GraphicsFeatureFactory.jm_getInstance_0))
        (setf l_graphicsFeature (slot-value l_graphicsFeatureFactory 'f_NONE))
        (setf l_features (Features.jm_getInstance_0))
        (if (jm_isFeature_1 l_features (slot-value l_graphicsFeatureFactory 'f_IMAGE_TO_ARRAY_GRAPHICS))
            (progn
            (setf l_graphicsFeature (slot-value l_graphicsFeatureFactory 'f_IMAGE_TO_ARRAY_GRAPHICS)))
            (if (jm_isFeature_1 l_features (slot-value l_graphicsFeatureFactory 'f_SPRITE_FULL_GRAPHICS))
            (progn
            (setf l_graphicsFeature (slot-value l_graphicsFeatureFactory 'f_SPRITE_FULL_GRAPHICS)))
            (if (jm_isFeature_1 l_features (slot-value l_graphicsFeatureFactory 'f_SPRITE_QUARTER_ROTATION_GRAPHICS))
            (progn
            (setf l_graphicsFeature (slot-value l_graphicsFeatureFactory 'f_SPRITE_QUARTER_ROTATION_GRAPHICS)))
            (if (jm_isFeature_1 l_features (slot-value l_graphicsFeatureFactory 'f_IMAGE_ROTATION_ON_THE_FLY))
            (progn
            (setf l_graphicsFeature (slot-value l_graphicsFeatureFactory 'f_IMAGE_ROTATION_ON_THE_FLY)))))))
        (cl-return-from jreturn (jm_getStringForFeature_1 this l_graphicsFeature)))))

    
(unless (fboundp 'jm_getStringForFeature_1) (cl-defgeneric jm_getStringForFeature_1 (this p1)))
(cl-defmethod jm_getStringForFeature_1 ((this GameGraphicsResourceUtil) l_graphicsFeature)
  (let (l_stringBuffer l_graphicsFeatureFactory l_features)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_graphicsFeatureFactory (GraphicsFeatureFactory.jm_getInstance_0))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (setf l_features (Features.jm_getInstance_0))
        (if (jm_isFeature_1 l_features (slot-value l_graphicsFeatureFactory 'f_VECTOR_GRAPHICS))
            (progn
            nil)
            (if (jm_isFeature_1 l_features (slot-value l_graphicsFeatureFactory 'f_IMAGE_GRAPHICS))
            (progn
            (if (or (eq l_graphicsFeature (slot-value l_graphicsFeatureFactory 'f_IMAGE_TO_ARRAY_GRAPHICS)) (eq l_graphicsFeature (slot-value l_graphicsFeatureFactory 'f_IMAGE_ROTATION_ON_THE_FLY)))
                (progn
                nil)
                (if (eq l_graphicsFeature (slot-value l_graphicsFeatureFactory 'f_SPRITE_FULL_GRAPHICS))
                (progn
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_SPRITE)))
                (if (eq l_graphicsFeature (slot-value l_graphicsFeatureFactory 'f_SPRITE_QUARTER_ROTATION_GRAPHICS))
                (progn
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_QUARTER))
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_SPRITE)))
                (progn
                (JR.throw (JR.newException "Exception" "None/Unknown Sub Image Resource Type Specified")))))))
            (if (jm_isAnyThreed_0 (OpenGLFeatureUtil.jm_getInstance_0))
            (progn
            (jm_append_1 l_stringBuffer (slot-value (CanvasStrings.jm_getInstance_0) 'f_OBJ_MODEL)))
            (progn
            (JR.throw (JR.newException "Exception" "None/Unknown Main Image Resource Type Specified"))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this GameGraphicsResourceUtil))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))


(JR.classPackage "GameGraphicsResourceUtil" "org.allbinary.game.layer.resources")

