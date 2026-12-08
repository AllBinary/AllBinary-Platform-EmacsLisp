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
;;;; package org.allbinary.opengles

(defclass GLUtil (JObject)
  ((f_BYTES_PER_FLOAT :initform 0)
   (f_NULL_FLOAT_BUFFER :initform nil)))

(defvar GLUtil.jcell_instance :jnone)
(defun GLUtil.jstatic_instance ()
  (when (eq GLUtil.jcell_instance :jnone) (setq GLUtil.jcell_instance nil) (setq GLUtil.jcell_instance (GLUtil.jnew_0)))
  GLUtil.jcell_instance)
(defun GLUtil.jset_instance (value) (setq GLUtil.jcell_instance value))
(gv-define-simple-setter GLUtil.jstatic_instance GLUtil.jset_instance)

(defun GLUtil.jnew_0 ()
  (let ((this (make-instance 'GLUtil)))
    (GLUtil.jinit_0 this)
    this))

(defun GLUtil.jinit_0 (this)
    (setf (slot-value this 'f_BYTES_PER_FLOAT) 4)
    (setf (slot-value this 'f_NULL_FLOAT_BUFFER) (jm_asFloatBuffer_0 (ByteBuffer.jm_allocateDirect_1 0)))
  this)

    
(defun GLUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GLUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_makeFloatBuffer3_3) (cl-defgeneric jm_makeFloatBuffer3_3 (this p1 p2 p3)))
(cl-defmethod jm_makeFloatBuffer3_3 ((this GLUtil) l_p_a l_p_b l_p_c)
  (let (l_b l_buffer)
    (cl-block jreturn
        (setf l_b (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* 3 (JR.lexicalField this 'f_BYTES_PER_FLOAT)))))
        (jm_order_1 l_b (ByteOrder.jm_nativeOrder_0))
        (setf l_buffer (jm_asFloatBuffer_0 l_b))
        (jm_put_1 l_buffer l_p_a)
        (jm_put_1 l_buffer l_p_b)
        (jm_put_1 l_buffer l_p_c)
        (jm_position_2 this l_buffer 0)
        (cl-return-from jreturn l_buffer))))

    
(unless (fboundp 'jm_makeFloatBuffer4_4) (cl-defgeneric jm_makeFloatBuffer4_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_makeFloatBuffer4_4 ((this GLUtil) l_p_a l_p_b l_p_c l_p_d)
  (let (l_b l_buffer)
    (cl-block jreturn
        (setf l_b (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* 4 (JR.lexicalField this 'f_BYTES_PER_FLOAT)))))
        (jm_order_1 l_b (ByteOrder.jm_nativeOrder_0))
        (setf l_buffer (jm_asFloatBuffer_0 l_b))
        (jm_put_1 l_buffer l_p_a)
        (jm_put_1 l_buffer l_p_b)
        (jm_put_1 l_buffer l_p_c)
        (jm_put_1 l_buffer l_p_d)
        (jm_position_2 this l_buffer 0)
        (cl-return-from jreturn l_buffer))))

    
(unless (fboundp 'jm_makeFloatBuffer_1) (cl-defgeneric jm_makeFloatBuffer_1 (this p1)))
(cl-defmethod jm_makeFloatBuffer_1 ((this GLUtil) l_byteBuffer)
  (let (l_b l_buffer l_unsigned l_v)
    (cl-block jreturn
        (setf l_b (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* (jm_limit_0 l_byteBuffer) (JR.lexicalField this 'f_BYTES_PER_FLOAT)))))
        (jm_order_1 l_b (ByteOrder.jm_nativeOrder_0))
        (setf l_buffer (jm_asFloatBuffer_0 l_b))
        (setf l_unsigned 0)
        (setf l_v 0.0)
        (cl-block jbreak (while (jm_hasRemaining_0 l_byteBuffer)
                (cl-block jcontinue
            (setf l_unsigned (logand (JR.i32 (jm_get_0 l_byteBuffer)) #xFF))
            (setf l_v (/ (float l_unsigned) 255.0))
            (jm_put_1 l_buffer l_v))))
        (jm_position_2 this l_buffer 0)
        (cl-return-from jreturn l_buffer))))

    
(unless (fboundp 'jm_position_2) (cl-defgeneric jm_position_2 (this p1 p2)))
(cl-defmethod jm_position_2 ((this GLUtil) l_buffer l_newPosition)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_position_1 l_buffer l_newPosition)))))

    
(unless (fboundp 'jm_rotateUVs_4) (cl-defgeneric jm_rotateUVs_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_rotateUVs_4 ((this GLUtil) l_uvs l_angleDegrees l_pivotU l_pivotV)
  (let (l_angleRad l_cosA l_sinA l_u l_v l_du l_dv l_ru l_rv l_i)
    (cl-block jreturn
        (setf l_angleRad (JR.math_toRadians (float l_angleDegrees)))
        (setf l_cosA (cos l_angleRad))
        (setf l_sinA (sin l_angleRad))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i (length l_uvs))
                (cl-block jcontinue
            (setf l_u (aref l_uvs l_i))
            (setf l_v (aref l_uvs (JR.i32 (+ l_i 1))))
            (setf l_du (- l_u l_pivotU))
            (setf l_dv (- l_v l_pivotV))
            (setf l_ru (+ (float (- (* (float l_du) l_cosA) (* (float l_dv) l_sinA))) l_pivotU))
            (setf l_rv (+ (float (+ (* (float l_du) l_sinA) (* (float l_dv) l_cosA))) l_pivotV))
            (setf (aref l_uvs l_i) l_ru)
            (setf (aref l_uvs (JR.i32 (+ l_i 1))) l_rv))
                (setf l_i (JR.i32 (+ l_i 2)))))))))


(JR.classPackage "GLUtil" "org.allbinary.opengles")

