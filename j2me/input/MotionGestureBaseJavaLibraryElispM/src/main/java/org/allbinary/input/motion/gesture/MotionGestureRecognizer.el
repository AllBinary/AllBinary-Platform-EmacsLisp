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
;;;; package org.allbinary.input.motion.gesture

(defclass MotionGestureRecognizer (JObject)
  ((f_logUtil :initform nil)
   (f_j2seMath :initform nil)
   (f_origin :initform nil)
   (f_previous :initform nil)
   (f_intermediate :initform nil)
   (f_line :initform nil)
   (f_motionGesturesHandler :initform nil)
   (f_movedMotionGesturesHandler :initform nil)
   (f_scrolledMotionGesturesHandler :initform nil)
   (f_motionEventCircularPool :initform nil)))

    
(defun MotionGestureRecognizer.jnew_1 (l_id)
  (let ((this (make-instance 'MotionGestureRecognizer)))
    (MotionGestureRecognizer.jinit_1 this l_id)
    this))

(defun MotionGestureRecognizer.jinit_1 (this l_id)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_j2seMath) (J2SEMath.jm_getInstance_0))
    (setf (slot-value this 'f_origin) (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO))
    (setf (slot-value this 'f_previous) (JR.lexicalField this 'f_origin))
    (setf (slot-value this 'f_intermediate) (JR.lexicalField this 'f_origin))
    (setf (slot-value this 'f_line) (Line.jnew_2 (JR.lexicalField this 'f_origin) (JR.lexicalField this 'f_origin)))
    
    
    
    
  (let (l_motionGesturesHandler l_movedMotionGesturesHandler l_scrolledMotionGesturesHandler l_commonStrings)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_motionEventCircularPool) (MotionEventCircularPool.jm_createPool_1 l_id))
        (setf l_motionGesturesHandler (BasicEventHandler.jnew_0))
        (setf l_movedMotionGesturesHandler l_motionGesturesHandler)
        (setf l_scrolledMotionGesturesHandler l_motionGesturesHandler)
        (condition-case jcaught (progn
            (setf l_motionGesturesHandler (BasicMotionGesturesHandler.jm_getInstance_0))
            (setf l_movedMotionGesturesHandler (MovedMotionGesturesHandler.jm_getInstance_0))
            (setf l_scrolledMotionGesturesHandler (ScrolledMotionGesturesHandler.jm_getInstance_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_CONSTRUCTOR) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (setf (JR.lexicalField this 'f_motionGesturesHandler) l_motionGesturesHandler)
        (setf (JR.lexicalField this 'f_movedMotionGesturesHandler) l_movedMotionGesturesHandler)
        (setf (JR.lexicalField this 'f_scrolledMotionGesturesHandler) l_scrolledMotionGesturesHandler)))
  this)

    
(unless (fboundp 'jm_processPressedMotionEvent_3) (cl-defgeneric jm_processPressedMotionEvent_3 (this p1 p2 p3)))
(cl-defmethod jm_processPressedMotionEvent_3 ((this MotionGestureRecognizer) l_current l_deviceId l_button)
  (let (l_event)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_intermediate) (JR.lexicalField this 'f_origin))
        (setf (JR.lexicalField this 'f_previous) (JR.lexicalField this 'f_origin))
        (setf l_event (jm_getInstance_1 (JR.lexicalField this 'f_motionEventCircularPool) (slot-value (TouchMotionGestureFactory.jm_getInstance_0) 'f_PRESSED)))
        (jm_setPreviousPoint_1 l_event (JR.lexicalField this 'f_previous))
        (jm_setCurrentPoint_1 l_event l_current)
        (jm_fireEvent_1 (JR.lexicalField this 'f_motionGesturesHandler) l_event)
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_processReleasedMotionEvent_3) (cl-defgeneric jm_processReleasedMotionEvent_3 (this p1 p2 p3)))
(cl-defmethod jm_processReleasedMotionEvent_3 ((this MotionGestureRecognizer) l_current l_deviceId l_button)
  (let (l_event)
    (cl-block jreturn
        (setf l_event (jm_getInstance_1 (JR.lexicalField this 'f_motionEventCircularPool) (slot-value (TouchMotionGestureFactory.jm_getInstance_0) 'f_RELEASED)))
        (jm_setPreviousPoint_1 l_event (JR.lexicalField this 'f_previous))
        (jm_setCurrentPoint_1 l_event l_current)
        (jm_fireEvent_1 (JR.lexicalField this 'f_motionGesturesHandler) l_event)
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_processDraggedMotionEvent_3) (cl-defgeneric jm_processDraggedMotionEvent_3 (this p1 p2 p3)))
(cl-defmethod jm_processDraggedMotionEvent_3 ((this MotionGestureRecognizer) l_current l_deviceId l_buttonMask)
  (let (l_minimumMotionGesture l_gradient l_absGradient l_conf l_touchMotionGestureFactory l_newMotionGesture l_diagonalToleranceHigher l_diagonalToleranceLower l_event)
    (cl-block jreturn
        (if (or (eq (JR.lexicalField this 'f_previous) (JR.lexicalField this 'f_origin)) (eq (JR.lexicalField this 'f_intermediate) (JR.lexicalField this 'f_origin)))
            (progn
            (setf (JR.lexicalField this 'f_previous) l_current)
            (setf (JR.lexicalField this 'f_intermediate) l_current)
            (cl-return-from jreturn)))
        (jm_setP1_1 (JR.lexicalField this 'f_line) (JR.lexicalField this 'f_previous))
        (jm_setP2_1 (JR.lexicalField this 'f_line) l_current)
        (setf l_minimumMotionGesture (jm_getMinimumMotionGesture_0 (MotionGestureConfigurationFactory.jm_getInstance_0)))
        (if (and (< (jm_abs_1 (JR.lexicalField this 'f_j2seMath) (float (jm_getDeltaX_0 (JR.lexicalField this 'f_line)))) l_minimumMotionGesture) (< (jm_abs_1 (JR.lexicalField this 'f_j2seMath) (float (jm_getDeltaY_0 (JR.lexicalField this 'f_line)))) l_minimumMotionGesture))
            (progn
            (setf (JR.lexicalField this 'f_intermediate) l_current)
            (cl-return-from jreturn)))
        (setf l_gradient (jm_getGradient_0 (JR.lexicalField this 'f_line)))
        (setf l_absGradient (float (jm_abs_1 (JR.lexicalField this 'f_j2seMath) (float l_gradient))))
        (setf l_conf (MotionGestureConfigurationFactory.jm_getInstance_0))
        (setf l_touchMotionGestureFactory (TouchMotionGestureFactory.jm_getInstance_0))
        (setf l_newMotionGesture (slot-value l_touchMotionGestureFactory 'f_NO_MOTION))
        (setf l_diagonalToleranceHigher 12.0)
        (setf l_diagonalToleranceLower 12.0)
        (if (jm_isDiagonalMotionGestureAllowed_0 l_conf)
            (progn
            (setf l_diagonalToleranceHigher (float (JR.i32 (- 90 (jm_getDiagonalTolerance_0 l_conf)))))
            (setf l_diagonalToleranceLower (float (jm_getDiagonalTolerance_0 l_conf)))))
        (if (> l_absGradient (tan (JR.math_toRadians l_diagonalToleranceHigher)))
            (progn
            (if (> (jm_getDeltaY_0 (JR.lexicalField this 'f_line)) 0.0)
                (progn
                (setf l_newMotionGesture (slot-value l_touchMotionGestureFactory 'f_UP)))
                (progn
                (setf l_newMotionGesture (slot-value l_touchMotionGestureFactory 'f_DOWN)))))
            (progn
            (if (< l_absGradient (tan (JR.math_toRadians l_diagonalToleranceLower)))
                (progn
                (if (> (jm_getDeltaX_0 (JR.lexicalField this 'f_line)) 0.0)
                    (progn
                    (setf l_newMotionGesture (slot-value l_touchMotionGestureFactory 'f_LEFT)))
                    (progn
                    (setf l_newMotionGesture (slot-value l_touchMotionGestureFactory 'f_RIGHT)))))
                (progn
                (if (> l_gradient 0.0)
                    (progn
                    (if (> (jm_getDeltaX_0 (JR.lexicalField this 'f_line)) 0.0)
                        (progn
                        (setf l_newMotionGesture (slot-value l_touchMotionGestureFactory 'f_DIAGONAL_UP_LEFT)))
                        (progn
                        (setf l_newMotionGesture (slot-value l_touchMotionGestureFactory 'f_DIAGONAL_DOWN_RIGHT)))))
                    (progn
                    (if (> (jm_getDeltaX_0 (JR.lexicalField this 'f_line)) 0.0)
                        (progn
                        (setf l_newMotionGesture (slot-value l_touchMotionGestureFactory 'f_DIAGONAL_DOWN_LEFT)))
                        (progn
                        (setf l_newMotionGesture (slot-value l_touchMotionGestureFactory 'f_DIAGONAL_UP_RIGHT))))))))))
        (setf (JR.lexicalField this 'f_previous) l_current)
        (setf (JR.lexicalField this 'f_intermediate) l_current)
        (setf l_event (jm_getInstance_1 (JR.lexicalField this 'f_motionEventCircularPool) l_newMotionGesture))
        (jm_setPreviousPoint_1 l_event (JR.lexicalField this 'f_previous))
        (jm_setCurrentPoint_1 l_event l_current)
        (jm_fireEvent_1 (JR.lexicalField this 'f_motionGesturesHandler) l_event)
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_processMovedMotionEvent_3) (cl-defgeneric jm_processMovedMotionEvent_3 (this p1 p2 p3)))
(cl-defmethod jm_processMovedMotionEvent_3 ((this MotionGestureRecognizer) l_current l_deviceId l_button)
  (let (l_event)
    (cl-block jreturn
        (setf l_event (jm_getInstance_1 (JR.lexicalField this 'f_motionEventCircularPool) (slot-value (TouchMotionGestureFactory.jm_getInstance_0) 'f_NO_MOTION)))
        (jm_setPreviousPoint_1 l_event (JR.lexicalField this 'f_previous))
        (jm_setCurrentPoint_1 l_event l_current)
        (jm_fireEvent_1 (JR.lexicalField this 'f_movedMotionGesturesHandler) l_event)
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_processScrolledMotionEvent_3) (cl-defgeneric jm_processScrolledMotionEvent_3 (this p1 p2 p3)))
(cl-defmethod jm_processScrolledMotionEvent_3 ((this MotionGestureRecognizer) l_current l_deviceId l_button)
  (let (l_touchMotionGestureFactory l_newMotionGesture l_event)
    (cl-block jreturn
        (setf l_touchMotionGestureFactory (TouchMotionGestureFactory.jm_getInstance_0))
        (setf l_newMotionGesture (slot-value l_touchMotionGestureFactory 'f_NO_MOTION))
        (if (> l_button 0)
            (progn
            (setf l_newMotionGesture (slot-value l_touchMotionGestureFactory 'f_SCROLL_UP)))
            (if (< l_button 0)
            (progn
            (setf l_newMotionGesture (slot-value l_touchMotionGestureFactory 'f_SCROLL_DOWN)))))
        (setf l_event (jm_getInstance_1 (JR.lexicalField this 'f_motionEventCircularPool) l_newMotionGesture))
        (jm_setPreviousPoint_1 l_event (JR.lexicalField this 'f_previous))
        (jm_setCurrentPoint_1 l_event l_current)
        (jm_fireEvent_1 (JR.lexicalField this 'f_scrolledMotionGesturesHandler) l_event)
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_getMotionGesturesHandler_0) (cl-defgeneric jm_getMotionGesturesHandler_0 (this)))
(cl-defmethod jm_getMotionGesturesHandler_0 ((this MotionGestureRecognizer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_motionGesturesHandler)))))


(JR.classPackage "MotionGestureRecognizer" "org.allbinary.input.motion.gesture")

