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

(defclass HighScoresPaintable (Paintable)
  ((f_displayInfoSingleton :initform nil)
   (f_myFontProcessor :initform nil)
   (f_basicColor :initform nil)
   (f_highScores :initform nil)
   (f_anchor :initform 0)
   (f_charHeight :initform 0)))

(JR.registerInterfaces (quote HighScoresPaintable) (quote (ColorChangeListener UpdateMyFontInterface )))

    
(defun HighScoresPaintable.jnew_0 ()
  (let ((this (make-instance 'HighScoresPaintable)))
    (HighScoresPaintable.jinit_0 this)
    this))

(defun HighScoresPaintable.jinit_0 (this)
  (JR.superInit "Paintable" 0 this)
    (setf (slot-value this 'f_displayInfoSingleton) (DisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_myFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_basicColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE))
    (setf (slot-value this 'f_highScores) (NullHighScoresSingletonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT))
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this HighScoresPaintable) l_graphics)
  (let (l_font)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_charHeight) (jm_getHeight_0 l_font))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this HighScoresPaintable) l_eventObject)
  (let (l_colorChangeEvent)
    (cl-block jreturn
        (setf l_colorChangeEvent l_eventObject)
        (setf (JR.lexicalField this 'f_basicColor) (jm_getBasicColorP_0 l_colorChangeEvent)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this HighScoresPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_width l_height l_heading l_topScoresWidth l_charHeight l_columnTwoHeading l_columnTwoHeadingWidth l_index l_largestSecondColumnWidth l_list l_size l_vectorIndex l_highScore l_nextScoreWidth)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (setf l_width (jm_getLastWidth_0 (JR.lexicalField this 'f_displayInfoSingleton)))
        (setf l_height (jm_getLastHeight_0 (JR.lexicalField this 'f_displayInfoSingleton)))
        (jm_setColor_1 l_graphics (jm_intValue_0 (jm_getBasicColorP_0 this)))
        (setf l_heading (jm_getHeading_0 (JR.lexicalField this 'f_highScores)))
        (setf l_topScoresWidth (ash (jm_stringWidth_1 (jm_getFont_0 l_graphics) l_heading) (- (logand 1 31))))
        (setf l_charHeight (JR.lexicalField this 'f_charHeight))
        (jm_drawString_4 l_graphics l_heading (JR.i32 (- (ash l_width (- (logand 1 31))) l_topScoresWidth)) l_charHeight (JR.lexicalField this 'f_anchor))
        (jm_drawString_4 l_graphics (jm_getColumnOneHeading_0 (JR.lexicalField this 'f_highScores)) 10 (JR.i32 (* l_charHeight 3)) (JR.lexicalField this 'f_anchor))
        (setf l_columnTwoHeading (jm_getColumnTwoHeading_0 (JR.lexicalField this 'f_highScores)))
        (setf l_columnTwoHeadingWidth (jm_stringWidth_1 (jm_getFont_0 l_graphics) l_columnTwoHeading))
        (jm_drawString_4 l_graphics l_columnTwoHeading (JR.i32 (- (JR.i32 (- l_width 10)) l_columnTwoHeadingWidth)) (JR.i32 (* l_charHeight 3)) (JR.lexicalField this 'f_anchor))
        (setf l_index 4)
        (setf l_largestSecondColumnWidth l_columnTwoHeadingWidth)
        (setf l_list (jm_getList_0 (JR.lexicalField this 'f_highScores)))
        (setf l_size (jm_size_0 l_list))
        (setf l_vectorIndex 0)
        (setf l_highScore nil)
        (cl-block jbreak (while (and (< l_vectorIndex l_size) (< (JR.i32 (* l_charHeight l_index)) (JR.i32 (- l_height (JR.i32 (* l_charHeight 2))))))
                (cl-block jcontinue
            (setf l_highScore (aref (slot-value l_list 'f_objectArray) l_vectorIndex))
            (setf l_nextScoreWidth (jm_stringWidth_1 (jm_getFont_0 l_graphics) (jm_getScoreString_0 l_highScore)))
            (if (> l_nextScoreWidth l_largestSecondColumnWidth)
                (progn
                (setf l_largestSecondColumnWidth l_nextScoreWidth)))
            (setf l_vectorIndex (JR.i32 (+ l_vectorIndex 1))))))
        (setf l_vectorIndex 0)
        (cl-block jbreak (while (and (< l_vectorIndex l_size) (< (JR.i32 (* l_charHeight l_index)) (JR.i32 (- l_height (JR.i32 (* l_charHeight 2))))))
                (cl-block jcontinue
            (setf l_highScore (aref (slot-value l_list 'f_objectArray) l_vectorIndex))
            (jm_drawString_4 l_graphics (jm_getName_0 l_highScore) 10 (JR.i32 (* l_charHeight l_index)) (JR.lexicalField this 'f_anchor))
            (jm_drawString_4 l_graphics (jm_getScoreString_0 l_highScore) (JR.i32 (- (JR.i32 (- l_width 10)) l_largestSecondColumnWidth)) (JR.i32 (* l_charHeight l_index)) (JR.lexicalField this 'f_anchor))
            (setf l_index (JR.i32 (+ l_index 1)))
            (setf l_vectorIndex (JR.i32 (+ l_vectorIndex 1))))))))))

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this HighScoresPaintable) l_basicColor)
  (if (or (and l_basicColor (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicColor) (not (JR.instanceOf l_basicColor 'BasicColor)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicColor) l_basicColor)))))

    
(unless (fboundp 'jm_getBasicColorP_0) (cl-defgeneric jm_getBasicColorP_0 (this)))
(cl-defmethod jm_getBasicColorP_0 ((this HighScoresPaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_basicColor)))))

    
(unless (fboundp 'jm_setHighScores_1) (cl-defgeneric jm_setHighScores_1 (this p1)))
(cl-defmethod jm_setHighScores_1 ((this HighScoresPaintable) l_highScores)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_highScores) l_highScores))))
(JR.inheritStatics "HighScoresPaintable" "Paintable")
(JR.inheritStatics "HighScoresPaintable" "ColorChangeListener")
(JR.inheritStatics "HighScoresPaintable" "UpdateMyFontInterface")


(JR.classPackage "HighScoresPaintable" "org.allbinary.game.score")

