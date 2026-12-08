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
;;;; package org.allbinary.game.resource

(defclass FeaturedResourceFactory (JObject)
  ((f_logUtil :initform nil)
   (f_list :initform nil)
   (f_commonStrings :initform nil)
   (f_ANIMATION_FEATURES :initform nil)
   (f_IMAGE_LABEL :initform nil)
   (f_IMAGE_GRAPHICS_ARRAY :initform nil)
   (f_IMAGE_GRAPHICS_ROTATION :initform nil)
   (f_SPRITE_QUARTER :initform nil)
   (f_SPRITE_FULL :initform nil)
   (f_IS_LOADING_LEVEL_LABEL :initform nil)
   (f_IS_FEATURE :initform nil)
   (f_GAME_FEATURE_CONTROLLED :initform nil)))

    
(defun FeaturedResourceFactory.jnew_0 ()
  (let ((this (make-instance 'FeaturedResourceFactory)))
    (FeaturedResourceFactory.jinit_0 this)
    this))

(defun FeaturedResourceFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_ANIMATION_FEATURES) "Animation Features: Vector: ")
    (setf (slot-value this 'f_IMAGE_LABEL) " Image: ")
    (setf (slot-value this 'f_IMAGE_GRAPHICS_ARRAY) "Image Array: ")
    (setf (slot-value this 'f_IMAGE_GRAPHICS_ROTATION) "Image Rotate: ")
    (setf (slot-value this 'f_SPRITE_QUARTER) " Sprite Quarter: ")
    (setf (slot-value this 'f_SPRITE_FULL) " Sprite Full: ")
    (setf (slot-value this 'f_IS_LOADING_LEVEL_LABEL) " isLoadingLevel ")
    (setf (slot-value this 'f_IS_FEATURE) " isFeature: ")
    (setf (slot-value this 'f_GAME_FEATURE_CONTROLLED) "GameFeatureControlledInterface: ")
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this FeaturedResourceFactory) l_level)
  (let (l_size l_featureInterface l_isLoadingLevel l_isFeature l_index l_features l_graphicsFeatureFactory l_stringBuffer)
    (cl-block jreturn
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_list)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_featureInterface (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_index))
            (setf l_isLoadingLevel (jm_isLoadingLevel_1 l_featureInterface l_level))
            (setf l_isFeature (jm_isFeature_0 l_featureInterface))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendboolean_1 (jm_append_1 (jm_appendboolean_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_GAME_FEATURE_CONTROLLED)) (jm_toString_0 l_featureInterface)) (JR.lexicalField this 'f_IS_LOADING_LEVEL_LABEL)) (jm_getLevelString_1 (ResourceLoadingLevelFactory.jm_getInstance_0) l_level)) (slot-value (CommonSeps.jm_getInstance_0) 'f_COLON_SEP)) l_isLoadingLevel) (JR.lexicalField this 'f_IS_FEATURE)) l_isFeature)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))
            (if (and l_isLoadingLevel l_isFeature)
                (progn
                (jm_init_1 l_featureInterface l_level))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_features (Features.jm_getInstance_0))
        (setf l_graphicsFeatureFactory (GraphicsFeatureFactory.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_ANIMATION_FEATURES))
        (jm_appendboolean_1 l_stringBuffer (jm_isFeature_1 l_features (slot-value l_graphicsFeatureFactory 'f_VECTOR_GRAPHICS)))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_IMAGE_LABEL))
        (jm_appendboolean_1 l_stringBuffer (jm_isFeature_1 l_features (slot-value l_graphicsFeatureFactory 'f_IMAGE_GRAPHICS)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))
        (if (jm_isFeature_1 l_features (slot-value l_graphicsFeatureFactory 'f_IMAGE_GRAPHICS))
            (progn
            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_IMAGE_GRAPHICS_ARRAY))
            (jm_appendboolean_1 l_stringBuffer (jm_isFeature_1 l_features (slot-value l_graphicsFeatureFactory 'f_IMAGE_TO_ARRAY_GRAPHICS)))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_IMAGE_GRAPHICS_ROTATION))
            (jm_appendboolean_1 l_stringBuffer (jm_isFeature_1 l_features (slot-value l_graphicsFeatureFactory 'f_IMAGE_TO_ARRAY_GRAPHICS)))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_SPRITE_QUARTER))
            (jm_appendboolean_1 l_stringBuffer (jm_isFeature_1 l_features (slot-value l_graphicsFeatureFactory 'f_SPRITE_QUARTER_ROTATION_GRAPHICS)))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_SPRITE_FULL))
            (jm_appendboolean_1 l_stringBuffer (jm_isFeature_1 l_features (slot-value l_graphicsFeatureFactory 'f_SPRITE_FULL_GRAPHICS)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT)))))))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this FeaturedResourceFactory))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_list)))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this FeaturedResourceFactory) l_featureInterface)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonLabels.jm_getInstance_0) 'f_START_LABEL)) (jm_toString_1 (StringUtil.jm_getInstance_0) l_featureInterface))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_ADD))
        (jm_add_1 (JR.lexicalField this 'f_list) l_featureInterface))))

    
(unless (fboundp 'jm_getList_0) (cl-defgeneric jm_getList_0 (this)))
(cl-defmethod jm_getList_0 ((this FeaturedResourceFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_list)))))


(JR.classPackage "FeaturedResourceFactory" "org.allbinary.game.resource")

