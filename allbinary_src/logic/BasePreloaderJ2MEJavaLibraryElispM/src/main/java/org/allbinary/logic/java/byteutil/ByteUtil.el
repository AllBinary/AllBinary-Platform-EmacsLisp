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
;;;; package org.allbinary.logic.java.byteutil

(defclass ByteUtil (JObject)
  ())

(defvar ByteUtil.jcell_instance :jnone)
(defun ByteUtil.jstatic_instance ()
  (when (eq ByteUtil.jcell_instance :jnone) (setq ByteUtil.jcell_instance nil) (setq ByteUtil.jcell_instance (ByteUtil.jnew_0)))
  ByteUtil.jcell_instance)
(defun ByteUtil.jset_instance (value) (setq ByteUtil.jcell_instance value))
(gv-define-simple-setter ByteUtil.jstatic_instance ByteUtil.jset_instance)

    
(defun ByteUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ByteUtil.jstatic_instance)))))

    
(defun ByteUtil.jnew_0 ()
  (let ((this (make-instance 'ByteUtil)))
    (ByteUtil.jinit_0 this)
    this))

(defun ByteUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_xor_2) (cl-defgeneric jm_xor_2 (this p1 p2)))
(cl-defmethod jm_xor_2 ((this ByteUtil) l_array l_mask)
  (let (l_bytes l_size l_index l_currentByte)
    (cl-block jreturn
        (setf l_bytes (JR.tagArray "B" (JR.newArray 0 (length l_array))))
        (setf l_size (length l_array))
        (setf l_index 0)
        (setf l_currentByte 0)
        (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_currentByte (aref l_array l_index))
            (setf (aref l_bytes l_index) (JR.i8 (logxor l_currentByte l_mask)))
            (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_bytes))))

    
(unless (fboundp 'jm_not_1) (cl-defgeneric jm_not_1 (this p1)))
(cl-defmethod jm_not_1 ((this ByteUtil) l_array)
  (let (l_bytes l_size l_index)
    (cl-block jreturn
        (setf l_bytes (JR.tagArray "B" (JR.newArray 0 (length l_array))))
        (setf l_size (length l_array))
        (setf l_index 0)
        (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf (aref l_bytes l_index) (JR.i8 (lognot (aref l_array l_index))))
            (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_bytes))))

    
(unless (fboundp 'jm_xorByte_2) (cl-defgeneric jm_xorByte_2 (this p1 p2)))
(cl-defmethod jm_xorByte_2 ((this ByteUtil) l_array l_index)
  (let (l_mask)
    (cl-block jreturn
        (setf l_mask 0)
        (if (= l_index 0)
            (progn
            (setf l_mask 1)))
        (if (= l_index 1)
            (progn
            (setf l_mask 2)))
        (if (= l_index 2)
            (progn
            (setf l_mask 4)))
        (if (= l_index 3)
            (progn
            (setf l_mask 8)))
        (if (= l_index 4)
            (progn
            (setf l_mask 16)))
        (if (= l_index 5)
            (progn
            (setf l_mask 32)))
        (if (= l_index 6)
            (progn
            (setf l_mask 64)))
        (if (= l_index 7)
            (progn
            (setf l_mask (JR.i8 (JR.i32 (- 127))))))
        (cl-return-from jreturn (jm_xor_2 this l_array l_mask)))))

    
(unless (fboundp 'jm_compare_2) (cl-defgeneric jm_compare_2 (this p1 p2)))
(cl-defmethod jm_compare_2 ((this ByteUtil) l_newByteArray l_oldByteArray)
  (let (l_size l_index)
    (cl-block jreturn
        (if (/= (length l_newByteArray) (length l_oldByteArray))
            (progn
            (cl-return-from jreturn nil))
            (progn
            nil))
        (setf l_size (length l_newByteArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (if (/= (aref l_newByteArray l_index) (aref l_oldByteArray l_index))
                (progn
                (cl-return-from jreturn nil))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_compareWithStats_4) (cl-defgeneric jm_compareWithStats_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_compareWithStats_4 ((this ByteUtil) l_newByteArray l_newSize l_oldByteArray l_stats)
  (let (l_size l_index)
    (cl-block jreturn
        (if (/= l_newSize (length l_oldByteArray))
            (progn
            (setf (aref l_stats 0) (JR.i32 (- 1)))
            (setf (aref l_stats 2) l_newSize)
            (setf (aref l_stats 3) (length l_oldByteArray))
            (cl-return-from jreturn nil))
            (progn
            (setf (aref l_stats 0) l_newSize)))
        (setf (aref l_stats 1) 0)
        (setf l_size l_newSize)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (if (/= (aref l_newByteArray l_index) (aref l_oldByteArray l_index))
                (progn
                (cl-return-from jreturn nil)))
            (setf (aref l_stats 1) (JR.i32 (+ (aref l_stats 1) 1))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn t))))


(JR.classPackage "ByteUtil" "org.allbinary.logic.java.byteutil")

