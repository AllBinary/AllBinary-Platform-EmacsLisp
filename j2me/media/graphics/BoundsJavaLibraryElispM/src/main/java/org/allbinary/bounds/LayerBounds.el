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
;;;; package org.allbinary.bounds

(defclass LayerBounds (JObject)
  ((f_logUtil :initform nil)
   (f_rectangle :initform nil)))

(JR.registerInterfaces (quote LayerBounds) (quote (BoundsChangeEventListener )))

    
(defun LayerBounds.jnew_1 (l_rectangle)
  (let ((this (make-instance 'LayerBounds)))
    (LayerBounds.jinit_1 this l_rectangle)
    this))

(defun LayerBounds.jinit_1 (this l_rectangle)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rectangle) l_rectangle)))
  this)

    
(unless (fboundp 'jm_getRectangleP_0) (cl-defgeneric jm_getRectangleP_0 (this)))
(cl-defmethod jm_getRectangleP_0 ((this LayerBounds))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rectangle)))))

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this LayerBounds) l_boundsVisitorInterface)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this LayerBounds) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onBoundsChangeEvent_1) (cl-defgeneric jm_onBoundsChangeEvent_1 (this p1)))
(cl-defmethod jm_onBoundsChangeEvent_1 ((this LayerBounds) l_boundsChangeEvent)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rectangle) (jm_getRectangle_0 l_boundsChangeEvent)))))
(JR.inheritStatics "LayerBounds" "BoundsChangeEventListener")


(JR.classPackage "LayerBounds" "org.allbinary.bounds")

