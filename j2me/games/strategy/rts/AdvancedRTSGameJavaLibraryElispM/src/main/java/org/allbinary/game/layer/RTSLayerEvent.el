;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(defclass RTSLayerEvent (AllBinaryEventObject)
  ((f_rtsLayer :initform nil)))

    
(defun RTSLayerEvent.jnew_1 (l_rtsLayer)
  (let ((this (make-instance 'RTSLayerEvent)))
    (RTSLayerEvent.jinit_1 this l_rtsLayer)
    this))

(defun RTSLayerEvent.jinit_1 (this l_rtsLayer)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this l_rtsLayer)
    (setf (slot-value this 'f_rtsLayer) (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)) nil)))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this RTSLayerEvent))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.unescape "RTSLayerEvent: \\n"))
        (jm_append_1 l_stringBuffer "RTSLayer: ")
        (jm_append_1 l_stringBuffer (jm_toString_0 (jm_getRtsLayer_0 this)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getRtsLayer_0) (cl-defgeneric jm_getRtsLayer_0 (this)))
(cl-defmethod jm_getRtsLayer_0 ((this RTSLayerEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rtsLayer)))))

    
(unless (fboundp 'jm_setRtsLayer_1) (cl-defgeneric jm_setRtsLayer_1 (this p1)))
(cl-defmethod jm_setRtsLayer_1 ((this RTSLayerEvent) l_rtsLayer)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rtsLayer) l_rtsLayer))))
(JR.inheritStatics "RTSLayerEvent" "AllBinaryEventObject")


(JR.classPackage "RTSLayerEvent" "org.allbinary.game.layer")

