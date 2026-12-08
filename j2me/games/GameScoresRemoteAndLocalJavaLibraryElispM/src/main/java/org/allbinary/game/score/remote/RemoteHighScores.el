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
;;;; package org.allbinary.game.score.remote

(defclass RemoteHighScores (HighScores)
  ((f_logUtil :initform nil)
   (f_enumerationUtil :initform nil)
   (f_abeClientInformation :initform nil)
   (f_softwareInformation :initform nil)
   (f_ascending :initform nil)
   (f_ASCENDING :initform nil)))

(defvar RemoteHighScores.jcell_hashTable :jnone)
(defun RemoteHighScores.jstatic_hashTable ()
  (when (eq RemoteHighScores.jcell_hashTable :jnone) (setq RemoteHighScores.jcell_hashTable nil) (setq RemoteHighScores.jcell_hashTable (jm_createHashtable_0 (StdUtil.jm_getInstance_0))))
  RemoteHighScores.jcell_hashTable)
(defun RemoteHighScores.jset_hashTable (value) (setq RemoteHighScores.jcell_hashTable value))
(gv-define-simple-setter RemoteHighScores.jstatic_hashTable RemoteHighScores.jset_hashTable)

    
(defun RemoteHighScores.jnew_7 (l_abeClientInformation l_softwareInformation l_gameInfo l_heading l_columnTwoHeading l_ascending l_preload)
  (let ((this (make-instance 'RemoteHighScores)))
    (RemoteHighScores.jinit_7 this l_abeClientInformation l_softwareInformation l_gameInfo l_heading l_columnTwoHeading l_ascending l_preload)
    this))

(defun RemoteHighScores.jinit_7 (this l_abeClientInformation l_softwareInformation l_gameInfo l_heading l_columnTwoHeading l_ascending l_preload)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HighScores" 3 this (jm_toString_0 l_gameInfo) l_heading l_columnTwoHeading)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_enumerationUtil) (EnumerationUtil.jm_getInstance_0))
    
    
    
    (setf (slot-value this 'f_ASCENDING) "ASCENDING") nil)
        (setf (JR.lexicalField this 'f_abeClientInformation) l_abeClientInformation)
        (setf (JR.lexicalField this 'f_softwareInformation) l_softwareInformation)
        (jm_setAscending_1 this l_ascending)
        (if l_preload
            (progn
            (jm_process_3 (RemoteHighScoresProcessorFactory.jm_getInstance_0) this (JR.lexicalField this 'f_abeClientInformation) l_gameInfo)))))
  this)

    
(defun RemoteHighScores.jm_getInstance_6 (l_abeClientInformation l_softwareInformation l_gameInfo l_heading l_columnTwoHeading l_isAscending)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RemoteHighScores.jm_getInstancePreload_7 l_abeClientInformation l_softwareInformation l_gameInfo l_heading l_columnTwoHeading l_isAscending t)))))

    
(defun RemoteHighScores.jm_getInstancePreload_7 (l_abeClientInformation l_softwareInformation l_gameInfo l_heading l_columnTwoHeading l_isAscending l_preload)
  (let (l_logUtil l_highScores l_commonStrings)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (condition-case jcaught (progn
            (setf l_highScores (jm_get_1 (RemoteHighScores.jstatic_hashTable) l_gameInfo))
            (if (null l_highScores)
                (progn
                (setf l_highScores (RemoteHighScores.jnew_7 l_abeClientInformation l_softwareInformation l_gameInfo l_heading l_columnTwoHeading l_isAscending l_preload))
                (jm_put_2 (RemoteHighScores.jstatic_hashTable) l_gameInfo l_highScores)))
            (cl-return-from jreturn l_highScores)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) (RemoteErrorHighScoresSingletonFactory.jm_getInstance_0) (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)
            (cl-return-from jreturn (RemoteErrorHighScoresSingletonFactory.jm_getInstance_0)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addHighScore_1) (cl-defgeneric jm_addHighScore_1 (this p1)))
(cl-defmethod jm_addHighScore_1 ((this RemoteHighScores) l_newHighScore)
  (if (or (and l_newHighScore (with-no-warnings (cl-next-method-p)) (cl-find-class 'HighScore) (not (JR.instanceOf l_newHighScore 'HighScore)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_process_3 (RemoteHighScoresSubmissionProcessorFactory.jm_getInstance_0) this (JR.lexicalField this 'f_abeClientInformation) l_newHighScore)))))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this RemoteHighScores) l_hashtable)
  (let (l_vector l_NEXT_ELEMENT l_commonStrings l_enumeration l_nextElement l_size l_highScoreVector l_displayName l_score l_longScore l_highScore l_index)
    (cl-block jreturn
        (jm_clear_0 (jm_getList_0 this))
        (setf l_vector (jm_get_1 l_hashtable (slot-value (RemoteHighScoresData.jm_getInstance_0) 'f_HIGH_SCORES)))
        (if (not (null l_vector))
            (progn
            (setf l_size (jm_size_0 l_vector))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_highScoreVector (jm_get_1 l_vector l_index))
                (setf l_displayName (jm_get_1 l_highScoreVector 0))
                (setf l_score (jm_get_1 l_highScoreVector 1))
                (setf l_longScore (Long.jm_parseLong_1 l_score))
                (setf l_highScore (HighScore.jnew_4 (JR.i32 (- 1)) l_displayName nil l_longScore))
                (jm_add_1 (jm_getList_0 this) l_highScore))
                    (setf l_index (JR.i32 (+ l_index 1)))))))
            (progn
            (setf l_NEXT_ELEMENT (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonLabels.jm_getInstance_0) 'f_NEXT)) "Element: ")))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (setf l_enumeration (jm_elements_0 l_hashtable))
            (setf l_nextElement nil)
            (cl-block jbreak (while (jm_hasMoreElements_1 (JR.lexicalField this 'f_enumerationUtil) l_enumeration)
                    (cl-block jcontinue
                (setf l_nextElement (jm_nextElement_1 (JR.lexicalField this 'f_enumerationUtil) l_enumeration))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat l_NEXT_ELEMENT (JR.str l_nextElement)) this (slot-value l_commonStrings 'f_PROCESS))))))))))

    
(unless (fboundp 'jm_setAscending_1) (cl-defgeneric jm_setAscending_1 (this p1)))
(cl-defmethod jm_setAscending_1 ((this RemoteHighScores) l_ascending)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ascending) l_ascending))))

    
(unless (fboundp 'jm_getAscending_0) (cl-defgeneric jm_getAscending_0 (this)))
(cl-defmethod jm_getAscending_0 ((this RemoteHighScores))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_ascending)))))

    
(unless (fboundp 'jm_getSoftwareInformation_0) (cl-defgeneric jm_getSoftwareInformation_0 (this)))
(cl-defmethod jm_getSoftwareInformation_0 ((this RemoteHighScores))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_softwareInformation)))))
(JR.inheritStatics "RemoteHighScores" "HighScores")


(JR.classPackage "RemoteHighScores" "org.allbinary.game.score.remote")

