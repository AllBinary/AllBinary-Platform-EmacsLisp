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
;;;; package org.allbinary.logic.math.permutations

(defclass OrderedIntArrayPermutationUtil (JObject)
  ((f_TOTAL_ITERATIONS_TABLE :initform nil)
   (f_FINISHED :initform nil)))

(defvar OrderedIntArrayPermutationUtil.jcell_instance :jnone)
(defun OrderedIntArrayPermutationUtil.jstatic_instance ()
  (when (eq OrderedIntArrayPermutationUtil.jcell_instance :jnone) (setq OrderedIntArrayPermutationUtil.jcell_instance nil) (setq OrderedIntArrayPermutationUtil.jcell_instance (OrderedIntArrayPermutationUtil.jnew_0)))
  OrderedIntArrayPermutationUtil.jcell_instance)
(defun OrderedIntArrayPermutationUtil.jset_instance (value) (setq OrderedIntArrayPermutationUtil.jcell_instance value))
(gv-define-simple-setter OrderedIntArrayPermutationUtil.jstatic_instance OrderedIntArrayPermutationUtil.jset_instance)

    
(defun OrderedIntArrayPermutationUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OrderedIntArrayPermutationUtil.jstatic_instance)))))

    
(defun OrderedIntArrayPermutationUtil.jnew_0 ()
  (let ((this (make-instance 'OrderedIntArrayPermutationUtil)))
    (OrderedIntArrayPermutationUtil.jinit_0 this)
    this))

(defun OrderedIntArrayPermutationUtil.jinit_0 (this)
    (setf (slot-value this 'f_TOTAL_ITERATIONS_TABLE) "Total Iterations: ")
    (setf (slot-value this 'f_FINISHED) (JR.unescape "\\nFINISHED"))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getNext_1) (cl-defgeneric jm_getNext_1 (this p1)))
(cl-defmethod jm_getNext_1 ((this OrderedIntArrayPermutationUtil) l_data)
  (let (l_length l_i l_j)
    (cl-block jreturn
        (setf l_length (length l_data))
        (setf l_i (JR.i32 (- l_length 1)))
        (cl-block jbreak (while (>= (aref l_data (JR.i32 (- l_i 1))) (aref l_data l_i))
                (cl-block jcontinue
            (setf l_i (JR.i32 (- l_i 1))))))
        (setf l_j l_length)
        (cl-block jbreak (while (<= (aref l_data (JR.i32 (- l_j 1))) (aref l_data (JR.i32 (- l_i 1))))
                (cl-block jcontinue
            (setf l_j (JR.i32 (- l_j 1))))))
        (jm_swap_3 this l_data (JR.i32 (- l_i 1)) (JR.i32 (- l_j 1)))
        (setf l_i (JR.i32 (+ l_i 1)))
        (setf l_j l_length)
        (cl-block jbreak (while (< l_i l_j)
                (cl-block jcontinue
            (jm_swap_3 this l_data (JR.i32 (- l_i 1)) (JR.i32 (- l_j 1)))
            (setf l_i (JR.i32 (+ l_i 1)))
            (setf l_j (JR.i32 (- l_j 1)))))))))

    
(unless (fboundp 'jm_swap_3) (cl-defgeneric jm_swap_3 (this p1 p2 p3)))
(cl-defmethod jm_swap_3 ((this OrderedIntArrayPermutationUtil) l_data l_a l_b)
  (let (l_temp)
    (cl-block jreturn
        (setf l_temp (aref l_data l_a))
        (setf (aref l_data l_a) (aref l_data l_b))
        (setf (aref l_data l_b) l_temp))))

    
(unless (fboundp 'jm_factorial_1) (cl-defgeneric jm_factorial_1 (this p1)))
(cl-defmethod jm_factorial_1 ((this OrderedIntArrayPermutationUtil) l_dataLength)
  (let (l_temp l_i)
    (cl-block jreturn
        (setf l_temp 1)
        (if (> l_dataLength 1)
            (progn
            (progn
                (setf l_i 1)
                (cl-block jbreak (while (<= l_i l_dataLength)
                    (cl-block jcontinue
                (setf l_temp (JR.i64 (* l_temp (JR.i64 l_i)))))
                    (setf l_i (JR.i32 (+ l_i 1))))))))
        (cl-return-from jreturn l_temp))))

    
(unless (fboundp 'jm_generate_2) (cl-defgeneric jm_generate_2 (this p1 p2)))
(cl-defmethod jm_generate_2 ((this OrderedIntArrayPermutationUtil) l_data l_visitor)
  (let (l_iterations l_count)
    (cl-block jreturn
        (setf l_iterations (jm_factorial_1 this (length l_data)))
        (JR.print (JR.lexicalField this 'f_TOTAL_ITERATIONS_TABLE))
        (JR.println (JR.str l_iterations))
        (progn
            (setf l_count 0)
            (cl-block jbreak (while (< l_count (JR.i64 (- l_iterations 1)))
                (cl-block jcontinue
            (jm_getNext_1 this l_data)
            (jm_visit_1 l_visitor this))
                (setf l_count (JR.i64 (+ l_count 1))))))
        (JR.println (JR.lexicalField this 'f_FINISHED)))))

    
(defun OrderedIntArrayPermutationUtil.jm_main_1 (l_args)
  (let (l_TOTAL l_data l_i l_permutationVisitor l_ORIGINAL_DATA_LABEL)
    (cl-block jreturn
        (setf l_TOTAL 3)
        (setf l_data (JR.tagArray "I" (JR.newArray 0 l_TOTAL)))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_TOTAL)
                (cl-block jcontinue
            (setf (aref l_data l_i) l_i))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (setf l_permutationVisitor (IntPermutationVisitor.jnew_1 l_data))
        (setf l_ORIGINAL_DATA_LABEL "Original Data: ")
        (JR.print l_ORIGINAL_DATA_LABEL)
        (jm_print_2 l_permutationVisitor l_data (StringMaker.jnew_0))
        (jm_generate_2 (OrderedIntArrayPermutationUtil.jm_getInstance_0) l_data l_permutationVisitor))))


(JR.classPackage "OrderedIntArrayPermutationUtil" "org.allbinary.logic.math.permutations")

