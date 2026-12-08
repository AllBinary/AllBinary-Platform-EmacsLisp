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
;;;; package org.allbinary.game.score

(defclass ScoreComparator (JObject)
  ((f_logUtil :initform nil)
   (f_isHighestBest :initform nil)))

(JR.registerInterfaces (quote ScoreComparator) (quote (RecordComparator )))

    
(defun ScoreComparator.jnew_1 (l_isHighestBest)
  (let ((this (make-instance 'ScoreComparator)))
    (ScoreComparator.jinit_1 this l_isHighestBest)
    this))

(defun ScoreComparator.jinit_1 (this l_isHighestBest)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_isHighestBest) l_isHighestBest)))
  this)

    
(unless (fboundp 'jm_getBestScore_0) (cl-defgeneric jm_getBestScore_0 (this)))
(cl-defmethod jm_getBestScore_0 ((this ScoreComparator))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (if (JR.lexicalField this 'f_isHighestBest) (Long.jstatic_MAX_VALUE) 0)))))

    
(unless (fboundp 'jm_compare_2) (cl-defgeneric jm_compare_2 (this p1 p2)))
(cl-defmethod jm_compare_2 ((this ScoreComparator) l_recordOne l_recordTwo)
  (let (l_byteArrayInputStreamOne l_inputStreamOne l_byteArrayInputStreamTwo l_inputStreamTwo l_scoreOne l_scoreTwo l_commonStrings)
    (cl-block jreturn
        (setf l_byteArrayInputStreamOne (ByteArrayInputStream.jnew_1 l_recordOne))
        (setf l_inputStreamOne (DataInputStream.jnew_1 l_byteArrayInputStreamOne))
        (setf l_byteArrayInputStreamTwo (ByteArrayInputStream.jnew_1 l_recordTwo))
        (setf l_inputStreamTwo (DataInputStream.jnew_1 l_byteArrayInputStreamTwo))
        (setf l_scoreOne 0)
        (setf l_scoreTwo 0)
        (condition-case jcaught (progn
            (jm_readUTF_0 l_inputStreamOne)
            (jm_readUTF_0 l_inputStreamTwo)
            (setf l_scoreOne (jm_readLong_0 l_inputStreamOne))
            (setf l_scoreTwo (jm_readLong_0 l_inputStreamTwo))) (error (cond
 ((JR.catchMatches jcaught (quote (EOFException ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "compare" l_e)))
 ((JR.catchMatches jcaught (quote (IOException ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "compare" l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "compare" l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (if (JR.lexicalField this 'f_isHighestBest)
            (progn
            (cl-return-from jreturn (jm_getHighTooLow_2 this l_scoreOne l_scoreTwo)))
            (progn
            (cl-return-from jreturn (jm_getLowTooHigh_2 this l_scoreOne l_scoreTwo)))))))

    
(unless (fboundp 'jm_getHighTooLow_2) (cl-defgeneric jm_getHighTooLow_2 (this p1 p2)))
(cl-defmethod jm_getHighTooLow_2 ((this ScoreComparator) l_scoreOne l_scoreTwo)
  (let ()
    (cl-block jreturn
        (if (> l_scoreOne l_scoreTwo)
            (progn
            (cl-return-from jreturn (RecordComparator.jstatic_PRECEDES)))
            (if (< l_scoreOne l_scoreTwo)
            (progn
            (cl-return-from jreturn (RecordComparator.jstatic_FOLLOWS)))
            (progn
            (cl-return-from jreturn (RecordComparator.jstatic_EQUIVALENT))))))))

    
(unless (fboundp 'jm_getLowTooHigh_2) (cl-defgeneric jm_getLowTooHigh_2 (this p1 p2)))
(cl-defmethod jm_getLowTooHigh_2 ((this ScoreComparator) l_scoreOne l_scoreTwo)
  (let ()
    (cl-block jreturn
        (if (< l_scoreOne l_scoreTwo)
            (progn
            (cl-return-from jreturn (RecordComparator.jstatic_PRECEDES)))
            (if (> l_scoreOne l_scoreTwo)
            (progn
            (cl-return-from jreturn (RecordComparator.jstatic_FOLLOWS)))
            (progn
            (cl-return-from jreturn (RecordComparator.jstatic_EQUIVALENT))))))))
(JR.inheritStatics "ScoreComparator" "RecordComparator")


(JR.classPackage "ScoreComparator" "org.allbinary.game.score")

