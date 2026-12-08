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
;;;; package org.allbinary.animation.resource

(defclass BaseResourceAnimationInterfaceFactoryInterfaceFactory (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_hashtable :initform nil)
   (f_rectangleHashtable :initform nil)
   (f_rectangleArrayOfArraysHashtable :initform nil)
   (f_name :initform nil)
   (f_initialized :initform nil)))

(JR.registerInterfaces (quote BaseResourceAnimationInterfaceFactoryInterfaceFactory) (quote (FeatureResourceAnimationInterfaceFactoryInterface )))

    
(defun BaseResourceAnimationInterfaceFactoryInterfaceFactory.jnew_4 (l_name l_hashtable l_rectangleHashtable l_rectangleArrayHashtable)
  (let ((this (make-instance 'BaseResourceAnimationInterfaceFactoryInterfaceFactory)))
    (BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit_4 this l_name l_hashtable l_rectangleHashtable l_rectangleArrayHashtable)
    this))

(defun BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit_4 (this l_name l_hashtable l_rectangleHashtable l_rectangleArrayHashtable)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_hashtable) l_hashtable)
        (setf (JR.lexicalField this 'f_rectangleHashtable) l_rectangleHashtable)
        (setf (JR.lexicalField this 'f_rectangleArrayOfArraysHashtable) l_rectangleArrayHashtable)
        (setf (JR.lexicalField this 'f_name) l_name)))
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this BaseResourceAnimationInterfaceFactoryInterfaceFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this BaseResourceAnimationInterfaceFactoryInterfaceFactory) l_level)
  (let (l_commonStrings)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Available List of Animations: ") (jm_toString_0 (JR.lexicalField this 'f_hashtable)))) this (slot-value l_commonStrings 'f_INIT))
        (jm_setInitialized_1 this t))))

    
(unless (fboundp 'jm_initImageCache_2) (cl-defgeneric jm_initImageCache_2 (this p1 p2)))
(cl-defmethod jm_initImageCache_2 ((this BaseResourceAnimationInterfaceFactoryInterfaceFactory) l_imageCache l_level)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_add_2) (cl-defgeneric jm_add_2 (this p1 p2)))
(cl-defmethod jm_add_2 ((this BaseResourceAnimationInterfaceFactoryInterfaceFactory) l_resource l_animationInterfaceFactoryInterface)
  (let ()
    (cl-block jreturn
        (if (jm_containsKey_1 (JR.lexicalField this 'f_hashtable) l_resource)
            (progn
            (JR.throw (JR.newException "Exception" (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Resource Already Created: ") l_resource))))))
        (jm_put_2 (JR.lexicalField this 'f_hashtable) l_resource l_animationInterfaceFactoryInterface))))

    
(unless (fboundp 'jm_getBasicAnimationInterfaceFactoryInstance_1) (cl-defgeneric jm_getBasicAnimationInterfaceFactoryInstance_1 (this p1)))
(cl-defmethod jm_getBasicAnimationInterfaceFactoryInstance_1 ((this BaseResourceAnimationInterfaceFactoryInterfaceFactory) l_resource)
  (let (l_basicAnimationInterfaceFactoryInterfaceCanBeNull)
    (cl-block jreturn
        (setf l_basicAnimationInterfaceFactoryInterfaceCanBeNull (jm_get_1 (JR.lexicalField this 'f_hashtable) l_resource))
        (if (null l_basicAnimationInterfaceFactoryInterfaceCanBeNull)
            (progn
            (cl-return-from jreturn (NullAnimationFactory.jstatic_NULL_NOT_FOR_USE_ANIMATION_FACTORY))))
        (cl-return-from jreturn l_basicAnimationInterfaceFactoryInterfaceCanBeNull))))

    
(unless (fboundp 'jm_getRectangle_1) (cl-defgeneric jm_getRectangle_1 (this p1)))
(cl-defmethod jm_getRectangle_1 ((this BaseResourceAnimationInterfaceFactoryInterfaceFactory) l_resource)
  (let (l_rectangleCanBeNull)
    (cl-block jreturn
        (setf l_rectangleCanBeNull (jm_get_1 (JR.lexicalField this 'f_rectangleHashtable) l_resource))
        (if (null l_rectangleCanBeNull)
            (progn
            (cl-return-from jreturn (RectangleFactory.jstatic_SINGLETON))))
        (cl-return-from jreturn l_rectangleCanBeNull))))

    
(unless (fboundp 'jm_addRectangle_2) (cl-defgeneric jm_addRectangle_2 (this p1 p2)))
(cl-defmethod jm_addRectangle_2 ((this BaseResourceAnimationInterfaceFactoryInterfaceFactory) l_resource l_rectangle)
  (let ()
    (cl-block jreturn
        (jm_put_2 (JR.lexicalField this 'f_rectangleHashtable) l_resource l_rectangle))))

    
(unless (fboundp 'jm_getRectangleArrayOfArrays_1) (cl-defgeneric jm_getRectangleArrayOfArrays_1 (this p1)))
(cl-defmethod jm_getRectangleArrayOfArrays_1 ((this BaseResourceAnimationInterfaceFactoryInterfaceFactory) l_resource)
  (let (l_valueCanBeNull l_rectangleArrayOfArrays)
    (cl-block jreturn
        (setf l_valueCanBeNull (jm_get_1 (JR.lexicalField this 'f_rectangleArrayOfArraysHashtable) l_resource))
        (if (not (null l_valueCanBeNull))
            (progn
            (setf l_rectangleArrayOfArrays l_valueCanBeNull)
            (cl-return-from jreturn l_rectangleArrayOfArrays))
            (progn
            (cl-return-from jreturn (RectangleFactory.jstatic_ARRAY_OF_ARRAYS)))))))

    
(unless (fboundp 'jm_addRectangleArrayOfArrays_2) (cl-defgeneric jm_addRectangleArrayOfArrays_2 (this p1 p2)))
(cl-defmethod jm_addRectangleArrayOfArrays_2 ((this BaseResourceAnimationInterfaceFactoryInterfaceFactory) l_resource l_rectangleArrayOfArrays)
  (let ()
    (cl-block jreturn
        (jm_put_2 (JR.lexicalField this 'f_rectangleArrayOfArraysHashtable) l_resource l_rectangleArrayOfArrays))))

    
(unless (fboundp 'jm_isFeature_0) (cl-defgeneric jm_isFeature_0 (this)))
(cl-defmethod jm_isFeature_0 ((this BaseResourceAnimationInterfaceFactoryInterfaceFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isLoadingLevel_1) (cl-defgeneric jm_isLoadingLevel_1 (this p1)))
(cl-defmethod jm_isLoadingLevel_1 ((this BaseResourceAnimationInterfaceFactoryInterfaceFactory) l_level)
  (let (l_resourceLoadingLevelFactory)
    (cl-block jreturn
        (setf l_resourceLoadingLevelFactory (ResourceLoadingLevelFactory.jm_getInstance_0))
        (if (= l_level (jm_getLevel_0 (slot-value l_resourceLoadingLevelFactory 'f_LOAD_ALL)))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this BaseResourceAnimationInterfaceFactoryInterfaceFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.className this)) (slot-value (CommonSeps.jm_getInstance_0) 'f_SEMICOLON)) (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)) (JR.lexicalField this 'f_name)))))))

    
(unless (fboundp 'jm_getHashtable_0) (cl-defgeneric jm_getHashtable_0 (this)))
(cl-defmethod jm_getHashtable_0 ((this BaseResourceAnimationInterfaceFactoryInterfaceFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_hashtable)))))

    
(unless (fboundp 'jm_getRectangleHashtable_0) (cl-defgeneric jm_getRectangleHashtable_0 (this)))
(cl-defmethod jm_getRectangleHashtable_0 ((this BaseResourceAnimationInterfaceFactoryInterfaceFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rectangleHashtable)))))

    
(unless (fboundp 'jm_getRectangleArrayOfArraysHashtable_0) (cl-defgeneric jm_getRectangleArrayOfArraysHashtable_0 (this)))
(cl-defmethod jm_getRectangleArrayOfArraysHashtable_0 ((this BaseResourceAnimationInterfaceFactoryInterfaceFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rectangleArrayOfArraysHashtable)))))

    
(unless (fboundp 'jm_setInitialized_1) (cl-defgeneric jm_setInitialized_1 (this p1)))
(cl-defmethod jm_setInitialized_1 ((this BaseResourceAnimationInterfaceFactoryInterfaceFactory) l_initialized)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_initialized) l_initialized))))

    
(unless (fboundp 'jm_isInitialized_0) (cl-defgeneric jm_isInitialized_0 (this)))
(cl-defmethod jm_isInitialized_0 ((this BaseResourceAnimationInterfaceFactoryInterfaceFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_initialized)))))
(JR.inheritStatics "BaseResourceAnimationInterfaceFactoryInterfaceFactory" "FeatureResourceAnimationInterfaceFactoryInterface")


(JR.classPackage "BaseResourceAnimationInterfaceFactoryInterfaceFactory" "org.allbinary.animation.resource")

