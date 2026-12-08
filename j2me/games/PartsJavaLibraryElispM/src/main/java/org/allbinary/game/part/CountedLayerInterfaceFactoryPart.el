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
;;;; package org.allbinary.game.part

(defclass CountedLayerInterfaceFactoryPart (JObject)
  ((f_updateMyFontProcessor :initform nil)
   (f_myFontProcessor :initform nil)
   (f_animationInterface :initform nil)
   (f_total :initform 0)
   (f_totalString :initform nil)
   (f_xOffset :initform 0)
   (f_countedPickedUpLayerInterfaceFactory :initform nil)
   (f_primitiveLongUtil :initform nil)))

(JR.registerInterfaces (quote CountedLayerInterfaceFactoryPart) (quote (PartInterface UpdateMyFontInterface )))

(defvar CountedLayerInterfaceFactoryPart.jcell_NULL_COUNTED_LAYER_INTERFACE_FACTORY :jnone)
(defun CountedLayerInterfaceFactoryPart.jstatic_NULL_COUNTED_LAYER_INTERFACE_FACTORY ()
  (when (eq CountedLayerInterfaceFactoryPart.jcell_NULL_COUNTED_LAYER_INTERFACE_FACTORY :jnone) (setq CountedLayerInterfaceFactoryPart.jcell_NULL_COUNTED_LAYER_INTERFACE_FACTORY nil) (setq CountedLayerInterfaceFactoryPart.jcell_NULL_COUNTED_LAYER_INTERFACE_FACTORY (CountedLayerInterfaceFactoryPart.jnew_2 0 (CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY))))
  CountedLayerInterfaceFactoryPart.jcell_NULL_COUNTED_LAYER_INTERFACE_FACTORY)
(defun CountedLayerInterfaceFactoryPart.jset_NULL_COUNTED_LAYER_INTERFACE_FACTORY (value) (setq CountedLayerInterfaceFactoryPart.jcell_NULL_COUNTED_LAYER_INTERFACE_FACTORY value))
(gv-define-simple-setter CountedLayerInterfaceFactoryPart.jstatic_NULL_COUNTED_LAYER_INTERFACE_FACTORY CountedLayerInterfaceFactoryPart.jset_NULL_COUNTED_LAYER_INTERFACE_FACTORY)

    
(defun CountedLayerInterfaceFactoryPart.jnew_2 (l_total l_countedPickedUpLayerInterfaceFactory)
  (let ((this (make-instance 'CountedLayerInterfaceFactoryPart)))
    (CountedLayerInterfaceFactoryPart.jinit_2 this l_total l_countedPickedUpLayerInterfaceFactory)
    this))

(defun CountedLayerInterfaceFactoryPart.jinit_2 (this l_total l_countedPickedUpLayerInterfaceFactory)
    (setf (slot-value this 'f_updateMyFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor))
    (setf (slot-value this 'f_animationInterface) (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0))
    
    (setf (slot-value this 'f_totalString) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_CHAR_ARRAY))
    
    (setf (slot-value this 'f_countedPickedUpLayerInterfaceFactory) (CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_primitiveLongUtil) (PrimitiveLongUtil.jm_createPowerOfTen_1 1000))
        (jm_init_2 this l_total l_countedPickedUpLayerInterfaceFactory)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this CountedLayerInterfaceFactoryPart) l_graphics)
  (let (l_font)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (jm_setXOffset_1 this (JR.i32 (+ (jm_charsWidth_3 l_font (JR.lexicalField this 'f_totalString) 0 (jm_getCurrentTotalDigits_0 (JR.lexicalField this 'f_primitiveLongUtil))) (ash (jm_getSize_0 l_font) (- (logand 1 31))))))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this CountedLayerInterfaceFactoryPart) l_total l_countedPickedUpLayerInterfaceFactory)
  (let ()
    (cl-block jreturn
        (jm_setCountedPickedUpLayerInterfaceFactory_1 this l_countedPickedUpLayerInterfaceFactory)
        (setf (JR.lexicalField this 'f_total) l_total))))

    
(unless (fboundp 'jm_getInstance_4) (cl-defgeneric jm_getInstance_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getInstance_4 ((this CountedLayerInterfaceFactoryPart) l_hashtable l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (if (> (JR.lexicalField this 'f_total) 0)
            (progn
            (jm_setTotal_1 this (JR.i32 (- (JR.lexicalField this 'f_total) 1)))
            (cl-return-from jreturn (jm_getNextInstance_4 (jm_getCountedPickedUpLayerInterfaceFactory_0 this) l_hashtable l_x l_y l_z)))
            (progn
            (JR.throw (JR.newException "Exception" "No more left. Could use a listener to automatically remove")))))))

    
(unless (fboundp 'jm_getTotal_0) (cl-defgeneric jm_getTotal_0 (this)))
(cl-defmethod jm_getTotal_0 ((this CountedLayerInterfaceFactoryPart))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_total)))))

    
(unless (fboundp 'jm_setTotal_1) (cl-defgeneric jm_setTotal_1 (this p1)))
(cl-defmethod jm_setTotal_1 ((this CountedLayerInterfaceFactoryPart) l_total)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_total) l_total)
        (setf (JR.lexicalField this 'f_totalString) (jm_getCharArray_1 (JR.lexicalField this 'f_primitiveLongUtil) l_total))
        (setf (JR.lexicalField this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this CountedLayerInterfaceFactoryPart) l_graphics)
  (let ()
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics))))

    
(unless (fboundp 'jm_paintThreed_1) (cl-defgeneric jm_paintThreed_1 (this p1)))
(cl-defmethod jm_paintThreed_1 ((this CountedLayerInterfaceFactoryPart) l_graphics)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getAnimationInterface_0) (cl-defgeneric jm_getAnimationInterface_0 (this)))
(cl-defmethod jm_getAnimationInterface_0 ((this CountedLayerInterfaceFactoryPart))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_animationInterface)))))

    
(unless (fboundp 'jm_setAnimationInterface_1) (cl-defgeneric jm_setAnimationInterface_1 (this p1)))
(cl-defmethod jm_setAnimationInterface_1 ((this CountedLayerInterfaceFactoryPart) l_animationInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_animationInterface) l_animationInterface))))

    
(unless (fboundp 'jm_getXOffset_0) (cl-defgeneric jm_getXOffset_0 (this)))
(cl-defmethod jm_getXOffset_0 ((this CountedLayerInterfaceFactoryPart))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_xOffset)))))

    
(unless (fboundp 'jm_setXOffset_1) (cl-defgeneric jm_setXOffset_1 (this p1)))
(cl-defmethod jm_setXOffset_1 ((this CountedLayerInterfaceFactoryPart) l_totalStringWidth)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_xOffset) l_totalStringWidth))))

    
(unless (fboundp 'jm_getTotalString_0) (cl-defgeneric jm_getTotalString_0 (this)))
(cl-defmethod jm_getTotalString_0 ((this CountedLayerInterfaceFactoryPart))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_totalString)))))

    
(unless (fboundp 'jm_getCountedPickedUpLayerInterfaceFactory_0) (cl-defgeneric jm_getCountedPickedUpLayerInterfaceFactory_0 (this)))
(cl-defmethod jm_getCountedPickedUpLayerInterfaceFactory_0 ((this CountedLayerInterfaceFactoryPart))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_countedPickedUpLayerInterfaceFactory)))))

    
(unless (fboundp 'jm_setCountedPickedUpLayerInterfaceFactory_1) (cl-defgeneric jm_setCountedPickedUpLayerInterfaceFactory_1 (this p1)))
(cl-defmethod jm_setCountedPickedUpLayerInterfaceFactory_1 ((this CountedLayerInterfaceFactoryPart) l_countedPickedUpLayerInterfaceFactory)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_countedPickedUpLayerInterfaceFactory) l_countedPickedUpLayerInterfaceFactory))))
(JR.inheritStatics "CountedLayerInterfaceFactoryPart" "PartInterface")
(JR.inheritStatics "CountedLayerInterfaceFactoryPart" "UpdateMyFontInterface")


(JR.classPackage "CountedLayerInterfaceFactoryPart" "org.allbinary.game.part")

