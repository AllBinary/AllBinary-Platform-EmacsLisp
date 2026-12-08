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
;;;; package org.allbinary.animation.image

(defclass BaseImageAnimationFactory (JObject)
  ((f_animationFactoryImageScaleUtil :initform nil)
   (f_image :initform nil)
   (f_animationBehaviorFactory :initform nil)
   (f_sequenceArray :initform nil)
   (f_animationFactoryInitializationVisitor :initform nil)
   (f_scaleProperties :initform nil)))

(JR.registerInterfaces (quote BaseImageAnimationFactory) (quote (AnimationInterfaceFactoryInterface )))

    
(defun BaseImageAnimationFactory.jm_createFactoryBase_5 (l_image l_sequenceArray l_width l_height l_animationBehaviorFactory)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BaseImageAnimationFactory.jnew_7 l_image l_sequenceArray l_width l_height 0 0 l_animationBehaviorFactory)))))

    
(defun BaseImageAnimationFactory.jnew_7 (l_image l_sequenceArray l_width l_height l_dx l_dy l_animationBehaviorFactory)
  (let ((this (make-instance 'BaseImageAnimationFactory)))
    (BaseImageAnimationFactory.jinit_7 this l_image l_sequenceArray l_width l_height l_dx l_dy l_animationBehaviorFactory)
    this))

(defun BaseImageAnimationFactory.jinit_7 (this l_image l_sequenceArray l_width l_height l_dx l_dy l_animationBehaviorFactory)
    (setf (slot-value this 'f_animationFactoryImageScaleUtil) (AnimationFactoryImageScaleUtil.jm_getInstance_0))
    
    
    
    
    (setf (slot-value this 'f_scaleProperties) (ScaleProperties.jstatic_instance))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_animationFactoryInitializationVisitor) (AnimationFactoryInitializationVisitor.jnew_0))
        (setf (JR.lexicalField this 'f_image) l_image)
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_width) l_width)
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_height) l_height)
        (setf (JR.lexicalField this 'f_animationBehaviorFactory) l_animationBehaviorFactory)
        (setf (JR.lexicalField this 'f_sequenceArray) l_sequenceArray)
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) l_dx)
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) l_dy)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this BaseImageAnimationFactory) l_instanceId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) l_instanceId)))))

    
(unless (fboundp 'jm_getImage_0) (cl-defgeneric jm_getImage_0 (this)))
(cl-defmethod jm_getImage_0 ((this BaseImageAnimationFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_image)))))

    
(unless (fboundp 'jm_getSequenceArray_0) (cl-defgeneric jm_getSequenceArray_0 (this)))
(cl-defmethod jm_getSequenceArray_0 ((this BaseImageAnimationFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_sequenceArray)))))

    
(unless (fboundp 'jm_setInitialScale_1) (cl-defgeneric jm_setInitialScale_1 (this p1)))
(cl-defmethod jm_setInitialScale_1 ((this BaseImageAnimationFactory) l_scaleProperties)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_scaleProperties) l_scaleProperties)
        (if (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_shouldScale)
            (progn
            (setf (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleWidth) (JR.i32 (* (float (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_width)) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleX))))
            (setf (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight) (JR.i32 (* (float (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_height)) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleY)))))
            (progn
            nil)))))

    
(unless (fboundp 'jm_getAnimationFactoryInitializationVisitorP_0) (cl-defgeneric jm_getAnimationFactoryInitializationVisitorP_0 (this)))
(cl-defmethod jm_getAnimationFactoryInitializationVisitorP_0 ((this BaseImageAnimationFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_animationFactoryInitializationVisitor)))))

    
(unless (fboundp 'jm_getScalePropertiesP_0) (cl-defgeneric jm_getScalePropertiesP_0 (this)))
(cl-defmethod jm_getScalePropertiesP_0 ((this BaseImageAnimationFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_scaleProperties)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this BaseImageAnimationFactory))
  (let (l_commonSeps l_commonLabels l_stringBuffer)
    (cl-block jreturn
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (setf l_commonLabels (CommonLabels.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.superCall (quote JObject) (function jm_toString_0) this))
        (jm_append_1 l_stringBuffer (slot-value l_commonLabels 'f_HEIGHT_LABEL))
        (jm_appendint_1 l_stringBuffer (jm_getHeight_0 (JR.lexicalField this 'f_image)))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_SPACE))
        (jm_append_1 l_stringBuffer (jm_toString_0 (JR.lexicalField this 'f_animationFactoryInitializationVisitor)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "BaseImageAnimationFactory" "AnimationInterfaceFactoryInterface")


(JR.classPackage "BaseImageAnimationFactory" "org.allbinary.animation.image")

