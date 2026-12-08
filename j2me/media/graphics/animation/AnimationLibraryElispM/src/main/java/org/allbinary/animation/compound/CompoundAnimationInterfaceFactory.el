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
;;;; package org.allbinary.animation.compound

(defclass CompoundAnimationInterfaceFactory (JObject)
  ((f_basicAnimationInterfaceFactoryInterfaceArrayP :initform nil)
   (f_animationBehaviorFactory :initform nil)))

(JR.registerInterfaces (quote CompoundAnimationInterfaceFactory) (quote (AnimationInterfaceFactoryInterface )))

    
(defun CompoundAnimationInterfaceFactory.jnew_2 (l_basicAnimationInterfaceFactoryInterfaceArray l_animationBehaviorFactory)
  (let ((this (make-instance 'CompoundAnimationInterfaceFactory)))
    (CompoundAnimationInterfaceFactory.jinit_2 this l_basicAnimationInterfaceFactoryInterfaceArray l_animationBehaviorFactory)
    this))

(defun CompoundAnimationInterfaceFactory.jinit_2 (this l_basicAnimationInterfaceFactoryInterfaceArray l_animationBehaviorFactory)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicAnimationInterfaceFactoryInterfaceArrayP) l_basicAnimationInterfaceFactoryInterfaceArray)
        (setf (JR.lexicalField this 'f_animationBehaviorFactory) l_animationBehaviorFactory)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this CompoundAnimationInterfaceFactory) l_instanceId)
  (let (l_size l_animationInterfaceArray l_index)
    (cl-block jreturn
        (setf l_size (length (JR.lexicalField this 'f_basicAnimationInterfaceFactoryInterfaceArrayP)))
        (setf l_animationInterfaceArray (jm_createArray_1 this l_size))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf (aref l_animationInterfaceArray l_index) (jm_getInstance_1 (aref (JR.lexicalField this 'f_basicAnimationInterfaceFactoryInterfaceArrayP) l_index) l_instanceId)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_createAnimation_1 this l_animationInterfaceArray)))))

    
(unless (fboundp 'jm_createArray_1) (cl-defgeneric jm_createArray_1 (this p1)))
(cl-defmethod jm_createArray_1 ((this CompoundAnimationInterfaceFactory) l_size)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (NullAnimationFactory.jm_getFactoryInstance_0) 'f_EMPTY_ARRAY)))))

    
(unless (fboundp 'jm_createAnimation_1) (cl-defgeneric jm_createAnimation_1 (this p1)))
(cl-defmethod jm_createAnimation_1 ((this CompoundAnimationInterfaceFactory) l_animationInterfaceArray)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0)))))

    
(unless (fboundp 'jm_getBasicAnimationInterfaceFactoryInterfaceArray_0) (cl-defgeneric jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 (this)))
(cl-defmethod jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ((this CompoundAnimationInterfaceFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_basicAnimationInterfaceFactoryInterfaceArrayP)))))

    
(unless (fboundp 'jm_setInitialScale_1) (cl-defgeneric jm_setInitialScale_1 (this p1)))
(cl-defmethod jm_setInitialScale_1 ((this CompoundAnimationInterfaceFactory) l_scaleProperties)
  (let (l_size l_index)
    (cl-block jreturn
        (setf l_size (length (JR.lexicalField this 'f_basicAnimationInterfaceFactoryInterfaceArrayP)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_setInitialScale_1 (aref (JR.lexicalField this 'f_basicAnimationInterfaceFactoryInterfaceArrayP) l_index) l_scaleProperties))
                (setf l_index (JR.i32 (+ l_index 1)))))))))
(JR.inheritStatics "CompoundAnimationInterfaceFactory" "AnimationInterfaceFactoryInterface")


(JR.classPackage "CompoundAnimationInterfaceFactory" "org.allbinary.animation.compound")

