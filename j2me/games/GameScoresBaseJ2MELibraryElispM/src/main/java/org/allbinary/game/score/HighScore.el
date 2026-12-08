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

(defclass HighScore (JObject)
  ((f_id :initform 0)
   (f_name :initform nil)
   (f_gameInfo :initform nil)
   (f_score :initform 0)
   (f_scoreString :initform nil)))

    
(defun HighScore.jnew_4 (l_id l_name l_gameInfo l_score)
  (let ((this (make-instance 'HighScore)))
    (HighScore.jinit_4 this l_id l_name l_gameInfo l_score)
    this))

(defun HighScore.jinit_4 (this l_id l_name l_gameInfo l_score)
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_id) l_id)
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf (JR.lexicalField this 'f_gameInfo) l_gameInfo)
        (setf (JR.lexicalField this 'f_score) l_score)
        (setf (JR.lexicalField this 'f_scoreString) (JR.str (JR.lexicalField this 'f_score)))))
  this)

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this HighScore))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_id)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this HighScore))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_getScore_0) (cl-defgeneric jm_getScore_0 (this)))
(cl-defmethod jm_getScore_0 ((this HighScore))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_score)))))

    
(unless (fboundp 'jm_getAsBytes_0) (cl-defgeneric jm_getAsBytes_0 (this)))
(cl-defmethod jm_getAsBytes_0 ((this HighScore))
  (let (l_byteArrayOutputStream l_outputStream)
    (cl-block jreturn
        (setf l_byteArrayOutputStream (ByteArrayOutputStream.jnew_0))
        (setf l_outputStream (DataOutputStream.jnew_1 l_byteArrayOutputStream))
        (jm_writeUTF_1 l_outputStream (jm_getName_0 this))
        (jm_writeLong_1 l_outputStream (jm_getScore_0 this))
        (cl-return-from jreturn (jm_toByteArray_0 l_byteArrayOutputStream)))))

    
(unless (fboundp 'jm_getGameInfo_0) (cl-defgeneric jm_getGameInfo_0 (this)))
(cl-defmethod jm_getGameInfo_0 ((this HighScore))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameInfo)))))

    
(unless (fboundp 'jm_getScoreString_0) (cl-defgeneric jm_getScoreString_0 (this)))
(cl-defmethod jm_getScoreString_0 ((this HighScore))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_scoreString)))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this HighScore) l_name)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this HighScore))
  (let (l_commonSeps)
    (cl-block jreturn
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (cl-return-from jreturn (jm_toString_0 (jm_append_1 (jm_append_1 (jm_appendlong_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_name)) (slot-value l_commonSeps 'f_COLON)) (JR.lexicalField this 'f_score)) (slot-value l_commonSeps 'f_FORWARD_SLASH)) (JR.lexicalField this 'f_scoreString)))))))


(JR.classPackage "HighScore" "org.allbinary.game.score")

