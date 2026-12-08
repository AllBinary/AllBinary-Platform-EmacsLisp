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
;;;; package org.allbinary.game.tracking

(defclass TrackingEvent (AllBinaryEventObject)
  ((f_layerInterface :initform nil)))

    
(defun TrackingEvent.jnew_1 (l_allBinaryLayerInterface)
  (let ((this (make-instance 'TrackingEvent)))
    (TrackingEvent.jinit_1 this l_allBinaryLayerInterface)
    this))

(defun TrackingEvent.jinit_1 (this l_allBinaryLayerInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this l_allBinaryLayerInterface)
    (setf (slot-value this 'f_layerInterface) (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)) nil)
        (if (not (eq l_allBinaryLayerInterface (TrackingEventHandler.jm_getInstance_0)))
            (progn
            (jm_setLayerInterface_1 this l_allBinaryLayerInterface)))))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this TrackingEvent) l_anyType)
  (let ()
    (cl-block jreturn
        (jm_setSource_1 this l_anyType))))

    
(unless (fboundp 'jm_getLayerInterface_0) (cl-defgeneric jm_getLayerInterface_0 (this)))
(cl-defmethod jm_getLayerInterface_0 ((this TrackingEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_layerInterface)))))

    
(unless (fboundp 'jm_setLayerInterface_1) (cl-defgeneric jm_setLayerInterface_1 (this p1)))
(cl-defmethod jm_setLayerInterface_1 ((this TrackingEvent) l_layerInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_layerInterface) l_layerInterface))))

    
(unless (fboundp 'jm_setLayerInterfaceForCircularStaticPool_1) (cl-defgeneric jm_setLayerInterfaceForCircularStaticPool_1 (this p1)))
(cl-defmethod jm_setLayerInterfaceForCircularStaticPool_1 ((this TrackingEvent) l_layerInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_layerInterface) l_layerInterface))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this TrackingEvent))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.unescape "TrackingEvent: \\n"))
        (jm_append_1 l_stringBuffer "LayerInterface: ")
        (jm_append_1 l_stringBuffer (jm_toString_0 (JR.lexicalField this 'f_layerInterface)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "TrackingEvent" "AllBinaryEventObject")


(JR.classPackage "TrackingEvent" "org.allbinary.game.tracking")

