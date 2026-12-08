;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.animation

(defclass PathParser (JObject)
  ())

(defun PathParser.jnew_0 ()
  (let ((this (make-instance 'PathParser)))
    (PathParser.jinit_0 this)
    this))

(defun PathParser.jinit_0 (this)
  this)

    
(defun PathParser.jm_tokenize_1 (l_d)
  (let (l_tokens l_sb l_c l_i l_res)
    (cl-block jreturn
        (setf l_tokens (BasicArrayListD.jnew_0))
        (setf l_sb (StringBuffer.jnew_0))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i (length l_d))
                (cl-block jcontinue
            (setf l_c (JR.charAt l_d l_i))
            (if (or (or (or (or (= l_c 32) (= l_c ?\,)) (= l_c 9)) (= l_c 10)) (= l_c 13))
                (progn
                (if (> (jm_length_0 l_sb) 0)
                    (progn
                    (jm_add_1 l_tokens (jm_toString_0 l_sb))
                    (jm_setLength_1 l_sb 0))))
                (if (or (or (or (or (or (or (or (or (or (= l_c ?M) (= l_c ?m)) (= l_c ?L)) (= l_c ?l)) (= l_c ?V)) (= l_c ?v)) (= l_c ?C)) (= l_c ?c)) (= l_c ?Z)) (= l_c ?z))
                (progn
                (if (> (jm_length_0 l_sb) 0)
                    (progn
                    (jm_add_1 l_tokens (jm_toString_0 l_sb))
                    (jm_setLength_1 l_sb 0)))
                (jm_add_1 l_tokens (JR.charString l_c)))
                (progn
                (jm_append_1 l_sb (JR.charString l_c))))))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (if (> (jm_length_0 l_sb) 0)
            (progn
            (jm_add_1 l_tokens (jm_toString_0 l_sb))))
        (setf l_res (JR.newArray nil (jm_size_0 l_tokens)))
        (jm_toArrayType_1 l_tokens l_res)
        (cl-return-from jreturn l_res))))

    
(defun PathParser.jm_parsePath_4 (l_d l_outX l_outY l_maxPoints)
  (let (l_tokens l_count l_fixedPoint l_curX l_curY l_startX l_startY l_idx l_tok l_cmd l_x1 l_y1 l_x2 l_y2 l_x3 l_y3 l_y l_x)
    (cl-block jreturn
        (setf l_tokens (PathParser.jm_tokenize_1 l_d))
        (setf l_count (vector 0))
        (setf l_fixedPoint (FixedPoint.jm_getInstance_0))
        (setf l_curX 0)
        (setf l_curY 0)
        (setf l_startX 0)
        (setf l_startY 0)
        (setf l_idx 0)
        (cl-block jbreak (while (< l_idx (length l_tokens))
                (cl-block jcontinue
            (setf l_tok (aref l_tokens (prog1 l_idx (setf l_idx (JR.i32 (+ l_idx 1))))))
            (setf l_cmd (JR.charAt l_tok 0))
            (if (or (= l_cmd ?M) (= l_cmd ?m))
                (progn
                (setf l_x (jm_toFixed_1 l_fixedPoint (Double.jm_parseDouble_1 (aref l_tokens (prog1 l_idx (setf l_idx (JR.i32 (+ l_idx 1))))))))
                (setf l_y (jm_toFixed_1 l_fixedPoint (Double.jm_parseDouble_1 (aref l_tokens (prog1 l_idx (setf l_idx (JR.i32 (+ l_idx 1))))))))
                (if (= l_cmd ?m)
                    (progn
                    (setf l_x (JR.i32 (+ l_x l_curX)))
                    (setf l_y (JR.i32 (+ l_y l_curY)))))
                (setf l_curX l_x)
                (setf l_curY l_y)
                (setf l_startX l_x)
                (setf l_startY l_y)
                (setf (aref l_outX (aref l_count 0)) l_curX)
                (setf (aref l_outY (aref l_count 0)) l_curY)
                (setf (aref l_count 0) (JR.i32 (+ (aref l_count 0) 1))))
                (if (or (= l_cmd ?L) (= l_cmd ?l))
                (progn
                (setf l_x (jm_toFixed_1 l_fixedPoint (Double.jm_parseDouble_1 (aref l_tokens (prog1 l_idx (setf l_idx (JR.i32 (+ l_idx 1))))))))
                (setf l_y (jm_toFixed_1 l_fixedPoint (Double.jm_parseDouble_1 (aref l_tokens (prog1 l_idx (setf l_idx (JR.i32 (+ l_idx 1))))))))
                (if (= l_cmd ?l)
                    (progn
                    (setf l_x (JR.i32 (+ l_x l_curX)))
                    (setf l_y (JR.i32 (+ l_y l_curY)))))
                (setf l_curX l_x)
                (setf l_curY l_y)
                (setf (aref l_outX (aref l_count 0)) l_curX)
                (setf (aref l_outY (aref l_count 0)) l_curY)
                (setf (aref l_count 0) (JR.i32 (+ (aref l_count 0) 1))))
                (if (or (= l_cmd ?V) (= l_cmd ?v))
                (progn
                (setf l_y (jm_toFixed_1 l_fixedPoint (Double.jm_parseDouble_1 (aref l_tokens (prog1 l_idx (setf l_idx (JR.i32 (+ l_idx 1))))))))
                (if (= l_cmd ?v)
                    (progn
                    (setf l_y (JR.i32 (+ l_y l_curY)))))
                (setf l_curY l_y)
                (setf (aref l_outX (aref l_count 0)) l_curX)
                (setf (aref l_outY (aref l_count 0)) l_curY)
                (setf (aref l_count 0) (JR.i32 (+ (aref l_count 0) 1))))
                (if (or (= l_cmd ?C) (= l_cmd ?c))
                (progn
                (setf l_x1 (jm_toFixed_1 l_fixedPoint (Double.jm_parseDouble_1 (aref l_tokens (prog1 l_idx (setf l_idx (JR.i32 (+ l_idx 1))))))))
                (setf l_y1 (jm_toFixed_1 l_fixedPoint (Double.jm_parseDouble_1 (aref l_tokens (prog1 l_idx (setf l_idx (JR.i32 (+ l_idx 1))))))))
                (setf l_x2 (jm_toFixed_1 l_fixedPoint (Double.jm_parseDouble_1 (aref l_tokens (prog1 l_idx (setf l_idx (JR.i32 (+ l_idx 1))))))))
                (setf l_y2 (jm_toFixed_1 l_fixedPoint (Double.jm_parseDouble_1 (aref l_tokens (prog1 l_idx (setf l_idx (JR.i32 (+ l_idx 1))))))))
                (setf l_x3 (jm_toFixed_1 l_fixedPoint (Double.jm_parseDouble_1 (aref l_tokens (prog1 l_idx (setf l_idx (JR.i32 (+ l_idx 1))))))))
                (setf l_y3 (jm_toFixed_1 l_fixedPoint (Double.jm_parseDouble_1 (aref l_tokens (prog1 l_idx (setf l_idx (JR.i32 (+ l_idx 1))))))))
                (if (= l_cmd ?c)
                    (progn
                    (setf l_x1 (JR.i32 (+ l_x1 l_curX)))
                    (setf l_y1 (JR.i32 (+ l_y1 l_curY)))
                    (setf l_x2 (JR.i32 (+ l_x2 l_curX)))
                    (setf l_y2 (JR.i32 (+ l_y2 l_curY)))
                    (setf l_x3 (JR.i32 (+ l_x3 l_curX)))
                    (setf l_y3 (JR.i32 (+ l_y3 l_curY)))))
                (jm_flattenCubicBezier_12 (PGUtil.jm_getInstance_0) l_curX l_curY l_x1 l_y1 l_x2 l_y2 l_x3 l_y3 l_outX l_outY l_count l_maxPoints)
                (setf l_curX l_x3)
                (setf l_curY l_y3))
                (if (or (= l_cmd ?Z) (= l_cmd ?z))
                (progn
                (setf l_curX l_startX)
                (setf l_curY l_startY)
                (setf (aref l_outX (aref l_count 0)) l_curX)
                (setf (aref l_outY (aref l_count 0)) l_curY)
                (setf (aref l_count 0) (JR.i32 (+ (aref l_count 0) 1)))))))))
            (cl-block jbreak (while (and (< l_idx (length l_tokens)) (not (PathParser.jm_isCommand_1 (aref l_tokens l_idx))))
                    (cl-block jcontinue
                (if (or (or (or (= l_cmd ?M) (= l_cmd ?m)) (= l_cmd ?L)) (= l_cmd ?l))
                    (progn
                    (setf l_x (jm_toFixed_1 l_fixedPoint (Double.jm_parseDouble_1 (aref l_tokens (prog1 l_idx (setf l_idx (JR.i32 (+ l_idx 1))))))))
                    (setf l_y (jm_toFixed_1 l_fixedPoint (Double.jm_parseDouble_1 (aref l_tokens (prog1 l_idx (setf l_idx (JR.i32 (+ l_idx 1))))))))
                    (if (or (= l_cmd ?m) (= l_cmd ?l))
                        (progn
                        (setf l_x (JR.i32 (+ l_x l_curX)))
                        (setf l_y (JR.i32 (+ l_y l_curY)))))
                    (setf l_curX l_x)
                    (setf l_curY l_y)
                    (setf (aref l_outX (aref l_count 0)) l_curX)
                    (setf (aref l_outY (aref l_count 0)) l_curY)
                    (setf (aref l_count 0) (JR.i32 (+ (aref l_count 0) 1))))
                    (if (or (= l_cmd ?V) (= l_cmd ?v))
                    (progn
                    (setf l_y (jm_toFixed_1 l_fixedPoint (Double.jm_parseDouble_1 (aref l_tokens (prog1 l_idx (setf l_idx (JR.i32 (+ l_idx 1))))))))
                    (if (= l_cmd ?v)
                        (progn
                        (setf l_y (JR.i32 (+ l_y l_curY)))))
                    (setf l_curY l_y)
                    (setf (aref l_outX (aref l_count 0)) l_curX)
                    (setf (aref l_outY (aref l_count 0)) l_curY)
                    (setf (aref l_count 0) (JR.i32 (+ (aref l_count 0) 1))))))))))))
        (cl-return-from jreturn (aref l_count 0)))))

    
(defun PathParser.jm_isCommand_1 (l_tok)
  (let (l_c)
    (cl-block jreturn
        (setf l_c (JR.charAt l_tok 0))
        (cl-return-from jreturn (>= (JR.indexOf "MmLlVvCcZz" l_c) 0)))))


(JR.classPackage "PathParser" "org.allbinary.animation")

